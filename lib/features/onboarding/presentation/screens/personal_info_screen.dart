import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../core/presentation/widgets/app_dropdown.dart';
import '../../../../core/presentation/widgets/app_text_field.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../widgets/onboarding_step_layout.dart';
import '../providers/onboarding_provider.dart';

class PersonalInfoScreen extends ConsumerStatefulWidget {
  const PersonalInfoScreen({super.key});

  @override
  ConsumerState<PersonalInfoScreen> createState() => _PersonalInfoScreenState();
}

class _PersonalInfoScreenState extends ConsumerState<PersonalInfoScreen> {
  final _formKey = GlobalKey<FormState>();
  
  // Controllers to manage text input
  late TextEditingController _nameController;
  late TextEditingController _ageController;
  late TextEditingController _phoneController;
  late TextEditingController _emailController;
  late TextEditingController _dobController;
  
  DateTime? _selectedDate;

  @override
  void initState() {
    super.initState();
    final state = ref.read(onboardingProvider);
    _nameController = TextEditingController(text: state.fullName);
    _ageController = TextEditingController(text: state.age);
    _phoneController = TextEditingController(text: state.phoneNumber);
    _emailController = TextEditingController(); // State doesn't have email yet, assuming local for now or need to update provider
    _dobController = TextEditingController();
    
    // Listen to changes to update UI (for button state if needed, though mostly for real-time validation visual feedback)
    _nameController.addListener(() => setState(() {})); 
    _ageController.addListener(() => setState(() {}));
    _phoneController.addListener(() => setState(() {}));
    _emailController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _dobController.dispose();
    super.dispose();
  }

  void _saveData() {
    ref.read(onboardingProvider.notifier).updatePersonalInfo(
      fullName: _nameController.text,
      age: _ageController.text,
      phoneNumber: _phoneController.text,
      // Email and DOB would be saved here too if provider supported it
      // Blood group is updated directly via onChanged
    );
  }

  // Validators
  String? _validateName(String? value) {
    if (value == null || value.isEmpty) return "Required";
    final nameExp = RegExp(r'^[a-zA-Z\s]+$');
    if (value.length < 2) return "Minimum 2 characters";
    if (!nameExp.hasMatch(value)) return "Enter a valid full name (Alphabets only)";
    return null;
  }

  String? _validatePhone(String? value) {
    if (value == null || value.isEmpty) return "Required";
    final phoneExp = RegExp(r'^\d{10}$');
    if (!phoneExp.hasMatch(value)) return "Enter a valid mobile number (10 digits)";
    return null;
  }

  String? _validateAge(String? value) {
    if (value == null || value.isEmpty) return "Required";
    final age = int.tryParse(value);
    if (age == null || age < 0 || age > 120) return "Enter a valid age (0-120)";
    return null;
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) return null; // Optional? User request says "Email (Optional)" but then "Validate email format... Error: Enter a valid email address"
    // If it's optional, only validate if not empty
    final emailExp = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailExp.hasMatch(value)) return "Enter a valid email address";
    return null;
  }
  
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
        _dobController.text = "${picked.day}/${picked.month}/${picked.year}";
        
        // Calculate Age
        final age = DateTime.now().year - picked.year;
        // Adjust if birthday hasn't happened yet this year
        final isBeforeBirthday = DateTime.now().isBefore(DateTime(DateTime.now().year, picked.month, picked.day));
        final finalAge = isBeforeBirthday ? age - 1 : age;
        _ageController.text = finalAge.toString();
      });
    }
  }

  bool get _isFormValid {
    // Basic check for button enablement without triggering full validation visual errors prematurely if we don't want to
    // But since we want "Disable until pass", we can check controllers or use form key
    // Using controllers is safer to avoid showing red text before interaction
    // However, for strict correctness with the regexes, we should replicate logic or rely on form
    // Let's rely on simple checks for "Enablement" to avoid lag, or just check form.validate() ? No that shows errors.
    // I'll return true if all required fields have content, letting standard validation handle the specifics on interaction.
    // WAIT, requirement: "Disable Continue ... until all validations pass".
    // This implies I need to run validation.
    // I can run validation on the values without showing errors using the validator functions directly.
    return _validateName(_nameController.text) == null &&
           _validatePhone(_phoneController.text) == null &&
           _validateAge(_ageController.text) == null &&
           (_emailController.text.isEmpty || _validateEmail(_emailController.text) == null);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(onboardingProvider);
    
    // Check validity for button
    final isContinueEnabled = _isFormValid;

    return OnboardingStepLayout(
      currentStep: 3,
      totalSteps: 6,
      title: "Personal Information",
      subtitle: "Tell us a bit about yourself",
      isContinueEnabled: isContinueEnabled,
      onBack: () {
        _saveData();
        context.pop();
      },
      onContinue: () {
        if (_formKey.currentState!.validate()) {
          _saveData();
          context.push(AppRoutes.emergencyContact);
        }
      },
      child: Form(
        key: _formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: Column(
          children: [
            // Icon
             Center(
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: AppColors.cardBlueBg, // Matches screenshot
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.people_outline, 
                    color: AppColors.cardBlueIcon,
                    size: 40,
                  ),
                ),
              ),
            const SizedBox(height: 32),

            AppTextField(
              label: "Full Name",
              isRequired: true,
              controller: _nameController,
              hint: "John Doe",
              validator: _validateName,
            ),
            const SizedBox(height: 24),

            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: AppTextField(
                    label: "Age",
                    isRequired: true,
                    controller: _ageController,
                    hint: "72",
                    keyboardType: TextInputType.number,
                    validator: _validateAge,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 3,
                  child: AppDropdown<String>(
                    label: "Gender",
                    value: state.gender.isNotEmpty ? state.gender : null,
                    items: ["Male", "Female", "Other"]
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (val) {
                      if (val != null) {
                        ref.read(onboardingProvider.notifier).updatePersonalInfo(gender: val);
                      }
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 3,
                  child: AppDropdown<String>(
                    label: "Blood Group",
                    value: state.bloodGroup.isNotEmpty ? state.bloodGroup : null,
                    items: ["A+", "A-", "B+", "B-", "O+", "O-", "AB+", "AB-"]
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (val) {
                      if (val != null) {
                        ref.read(onboardingProvider.notifier).updatePersonalInfo(bloodGroup: val);
                      }
                    },
                  ),
                ),
              ],
            ),
             const SizedBox(height: 24),
            const SizedBox(height: 24),
            // DOB Field
            AppTextField(
               label: "Date of Birth",
               hint: "DD/MM/YYYY",
               controller: _dobController,
               readOnly: true, // Prevent manual typing to force picker
               onTap: () => _selectDate(context),
               // append calendar icon if possible, but AppTextField might not support suffixIcon yet. 
               // For now, click action is sufficient.
            ),
             const SizedBox(height: 24),

             AppTextField(
              label: "Phone Number",
              isRequired: true,
              controller: _phoneController,
              hint: "9876543210",
              keyboardType: TextInputType.phone,
              validator: _validatePhone,
            ),
             const SizedBox(height: 24),
            
             AppTextField(
              label: "Email (Optional)",
              controller: _emailController,
              hint: "john.doe@example.com",
              keyboardType: TextInputType.emailAddress,
              validator: _validateEmail,
            ),
             const SizedBox(height: 24),
             Text(
              "Old Reports & Prescriptions",
              style: AppTextStyles.titleMedium,
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ...state.reportPaths.map((path) => _buildReportThumbnail(path, ref)),
                      _buildAddButton(ref),
                    ],
                  ),
                   if (state.reportPaths.isEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(
                        "Scan or upload your previous medical records",
                        style: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondary),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
  Widget _buildReportThumbnail(String path, WidgetRef ref) {
    return Stack(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppColors.border),
            image: DecorationImage(
              image: FileImage(File(path)),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned(
          top: 4,
          right: 4,
          child: GestureDetector(
            onTap: () {
              ref.read(onboardingProvider.notifier).removeReport(path);
            },
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.close, size: 12, color: AppColors.error),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAddButton(WidgetRef ref) {
    return GestureDetector(
      onTap: () => _pickImage(ref),
      child: Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          color: AppColors.cardBlueBg,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.cardBlueIcon.withOpacity(0.3)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.add_a_photo_outlined, color: AppColors.cardBlueIcon, size: 24),
            const SizedBox(height: 4),
            Text("Add", style: AppTextStyles.bodySmall.copyWith(color: AppColors.cardBlueIcon)),
          ],
        ),
      ),
    );
  }

  Future<void> _pickImage(WidgetRef ref) async {
    final picker = ImagePicker();
    // Show dialog to choose camera or gallery
    showModalBottomSheet(
      context: context,
      builder: (ctx) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Gallery'),
              onTap: () async {
                Navigator.pop(ctx);
                final XFile? image = await picker.pickImage(source: ImageSource.gallery);
                if (image != null) {
                  ref.read(onboardingProvider.notifier).addReport(image.path);
                }
              },
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text('Camera'),
              onTap: () async {
                Navigator.pop(ctx);
                final XFile? image = await picker.pickImage(source: ImageSource.camera);
                if (image != null) {
                  ref.read(onboardingProvider.notifier).addReport(image.path);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
