import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'dart:math';
import '../../../../core/presentation/widgets/app_dropdown.dart';
import '../../../../core/presentation/widgets/app_text_field.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../widgets/onboarding_step_layout.dart';
import '../providers/onboarding_provider.dart';

class CaretakerPatientDetailsScreen extends ConsumerStatefulWidget {
  const CaretakerPatientDetailsScreen({super.key});

  @override
  ConsumerState<CaretakerPatientDetailsScreen> createState() => _CaretakerPatientDetailsScreenState();
}

class _CaretakerPatientDetailsScreenState extends ConsumerState<CaretakerPatientDetailsScreen> {
  final _formKey = GlobalKey<FormState>();
  
  late TextEditingController _nameController;
  late TextEditingController _dobController;
  late TextEditingController _phoneController;

  @override
  void initState() {
    super.initState();
    final state = ref.read(onboardingProvider);
    _nameController = TextEditingController(text: state.fullName);
    _dobController = TextEditingController(text: state.dob);
    _phoneController = TextEditingController(text: state.phoneNumber);
    
    // Auto-set generated ID if empty
    if (state.generatedHealthId.isEmpty) {
      final randomId = "JD-${2026}-${(1000 + Random().nextInt(9000))}";
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(onboardingProvider.notifier).updatePersonalInfo(generatedHealthId: randomId);
      });
    }

    // Auto-set Emergency Contact to Caretaker
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (state.caretakers.isNotEmpty) {
        final lastCaretaker = state.caretakers.last;
        ref.read(onboardingProvider.notifier).updateEmergencyContact(
          name: lastCaretaker.name,
          phone: lastCaretaker.phone,
          relationship: lastCaretaker.relation,
        );
      }
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _dobController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _saveData() {
    ref.read(onboardingProvider.notifier).updatePersonalInfo(
      fullName: _nameController.text,
      dob: _dobController.text,
      phoneNumber: _phoneController.text,
      age: "0", // Derive from DOB in real app
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(onboardingProvider);

    return OnboardingStepLayout(
      currentStep: 4,
      totalSteps: 4,
      title: "Patient Information",
      subtitle: "Enter details of the person you are caring for",
      ctaText: "Create Caretaker Account",
      onBack: () {
        _saveData();
        context.pop();
      },
      onContinue: () {
        if (_formKey.currentState!.validate()) {
          _saveData();
          context.push(AppRoutes.registrationSuccess);
        }
      },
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
                    Icons.person_outline, 
                    color: AppColors.cardBlueIcon,
                    size: 40,
                  ),
                ),
              ),
            const SizedBox(height: 32),
            
            AppTextField(
              label: "Patient Full Name",
              isRequired: true,
              controller: _nameController,
              hint: "John Doe",
              validator: (v) => (v == null || v.isEmpty) ? "Required" : null,
            ),
            const SizedBox(height: 24),
            
            Row(
              children: [
                Expanded(
                  flex: 3,
                  child: AppTextField(
                    label: "Date of Birth",
                    isRequired: true,
                    controller: _dobController,
                    hint: "DD/MM/YYYY",
                    keyboardType: TextInputType.datetime,
                    validator: (v) => (v == null || v.isEmpty) ? "Required" : null,
                  ),
                ),
                const SizedBox(width: 12),
                 Expanded(
                  flex: 2,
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
              ],
            ),
            const SizedBox(height: 24),
            
            Row(
              children: [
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
                const SizedBox(width: 12),
                Expanded(
                  flex: 4,
                   child: AppTextField(
                    label: "Mobile (Optional)",
                    isRequired: false,
                    controller: _phoneController,
                    hint: "+1 555-0123",
                    keyboardType: TextInputType.phone,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                children: [
                   Row(
                    children: [
                      const Icon(Icons.qr_code, color: AppColors.primary),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          "Generated Health ID: ${state.generatedHealthId.isNotEmpty ? state.generatedHealthId : 'Generating...'}",
                          style: AppTextStyles.titleSmall,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "This QR allows doctors to access patient records with consent",
                    style: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),
             const SizedBox(height: 24),
             
             // Emergency Contact Auto-Filled Notice
              Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F5E9), // Light Green
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.check_circle_outline, color: Color(0xFF2E7D32)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Emergency Contact Set",
                          style: AppTextStyles.titleSmall.copyWith(color: const Color(0xFF2E7D32)),
                        ),
                        Text(
                          "Caretaker set as primary contact",
                          style: AppTextStyles.bodySmall.copyWith(color: const Color(0xFF1B5E20)),
                        ),
                      ],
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
}
