import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/presentation/widgets/app_dropdown.dart';
import '../../../../core/presentation/widgets/app_text_field.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../widgets/onboarding_step_layout.dart';
import '../providers/onboarding_provider.dart';

class CaretakerDetailsScreen extends ConsumerStatefulWidget {
  const CaretakerDetailsScreen({super.key});

  @override
  ConsumerState<CaretakerDetailsScreen> createState() => _CaretakerDetailsScreenState();
}

class _CaretakerDetailsScreenState extends ConsumerState<CaretakerDetailsScreen> {
  final _formKey = GlobalKey<FormState>();
  
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  bool _consent = false;
  String? _relation = "Daughter";

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  void _clearForm() {
    _nameController.clear();
    _phoneController.clear();
    _emailController.clear();
    _addressController.clear();
    setState(() {
      _consent = false;
      _relation = "Daughter";
    });
  }

  void _saveCurrentCaretaker() {
      final info = CaretakerInfo(
        name: _nameController.text,
        phone: _phoneController.text,
        email: _emailController.text,
        address: _addressController.text,
        relation: _relation ?? "Other",
        consent: _consent,
      );
      ref.read(onboardingProvider.notifier).addCaretaker(info);
  }

  void _handleAddAnother() {
    if (_formKey.currentState!.validate()) {
      if (!_consent) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Please provide consent to proceed")),
        );
        return;
      }
      _saveCurrentCaretaker();
      _clearForm();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Caretaker added. Enter details for the next caretaker.")),
      );
    }
  }

  void _handleContinue() {
    // If form is filled, save it too. If empty and we have caretakers, proceed.
    // If empty and no caretakers, error.
    
    final isFormFilled = _nameController.text.isNotEmpty;
    final hasCaretakers = ref.read(onboardingProvider).caretakers.isNotEmpty;

    if (isFormFilled) {
      if (_formKey.currentState!.validate()) {
         if (!_consent) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Please provide consent to proceed")),
            );
            return;
          }
          _saveCurrentCaretaker();
          context.push(AppRoutes.caretakerPatientDetails);
      }
    } else if (hasCaretakers) {
      context.push(AppRoutes.caretakerPatientDetails);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please add at least one caretaker")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(onboardingProvider);
    final caretakerCount = state.caretakers.length + 1;

    return OnboardingStepLayout(
      currentStep: 3,
      totalSteps: 4,
      title: "Caretaker Information",
      subtitle: "Enter details for caretaker #$caretakerCount",
      onBack: () => context.pop(),
      onContinue: _handleContinue,
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            Center(
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: AppColors.cardBlueBg,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.shield_outlined, 
                    color: AppColors.cardBlueIcon,
                    size: 40,
                  ),
                ),
              ),
            const SizedBox(height: 24),
            
            // Show added caretakers summary
            if (state.caretakers.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Added Caretakers:", style: AppTextStyles.bodySmall),
                    const SizedBox(height: 8),
                    ...state.caretakers.asMap().entries.map((entry) {
                      final index = entry.key;
                      final c = entry.value;
                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          dense: true,
                          leading: CircleAvatar(child: Text("${index + 1}"), radius: 12),
                          title: Text(c.name),
                          subtitle: Text(c.relation),
                          trailing: IconButton(
                            icon: const Icon(Icons.close, size: 16),
                            onPressed: () {
                              ref.read(onboardingProvider.notifier).removeCaretaker(index);
                            },
                          ),
                        ),
                      );
                    }).toList(),
                    const Divider(),
                  ],
                ),
              ),

            AppTextField(
              label: "Full Name",
              isRequired: true,
              controller: _nameController,
              hint: "Jane Doe",
              validator: (v) => (v == null || v.isEmpty) ? "Required" : null,
            ),
            const SizedBox(height: 24),
            AppDropdown<String>(
              label: "Relationship to Patient",
              value: _relation,
              items: ["Son", "Daughter", "Spouse", "Nurse", "Other"]
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (val) {
                if (val != null) setState(() => _relation = val);
              },
            ),
            const SizedBox(height: 24),
            AppTextField(
              label: "Mobile Number",
              isRequired: true,
              controller: _phoneController,
              hint: "+1 555-0123",
              keyboardType: TextInputType.phone,
              validator: (v) => (v == null || v.isEmpty) ? "Required" : null,
            ),
            const SizedBox(height: 24),
            AppTextField(
              label: "Email",
              isRequired: true,
              controller: _emailController,
              hint: "jane@example.com",
              keyboardType: TextInputType.emailAddress,
              validator: (v) => (v == null || v.isEmpty || !v.contains('@')) ? "Valid email required" : null,
            ),
            const SizedBox(height: 24),
            AppTextField(
              label: "Address (Optional)",
              isRequired: false,
              controller: _addressController,
              hint: "123 Main St",
            ),
            const SizedBox(height: 24),
            CheckboxListTile(
              value: _consent,
              onChanged: (val) => setState(() => _consent = val ?? false),
              title: Text(
                "I confirm I have permission to manage this patient’s healthcare data",
                style: AppTextStyles.bodySmall,
              ),
              controlAffinity: ListTileControlAffinity.leading,
              contentPadding: EdgeInsets.zero,
              activeColor: AppColors.primary,
            ),
            const SizedBox(height: 24),
            OutlinedButton.icon(
              onPressed: _handleAddAnother,
              icon: const Icon(Icons.person_add),
              label: const Text("Save & Add Another Caretaker"),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
