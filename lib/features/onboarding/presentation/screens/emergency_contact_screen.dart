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

class EmergencyContactScreen extends ConsumerStatefulWidget {
  const EmergencyContactScreen({super.key});

  @override
  ConsumerState<EmergencyContactScreen> createState() => _EmergencyContactScreenState();
}

class _EmergencyContactScreenState extends ConsumerState<EmergencyContactScreen> {
  final _formKey = GlobalKey<FormState>();
  
  late TextEditingController _nameController;
  late TextEditingController _phoneController;

  @override
  void initState() {
    super.initState();
    final state = ref.read(onboardingProvider);
    _nameController = TextEditingController(text: state.emergencyContactName);
    _phoneController = TextEditingController(text: state.emergencyContactPhone);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _saveData() {
    ref.read(onboardingProvider.notifier).updateEmergencyContact(
      name: _nameController.text,
      phone: _phoneController.text,
      // Relationship via onChanged
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(onboardingProvider);
    
    return OnboardingStepLayout(
      currentStep: 4,
      totalSteps: 6,
      title: "Emergency Contact",
      subtitle: "Who should we contact in case of emergency?",
      onBack: () {
        _saveData();
        context.pop();
      },
      onContinue: () {
        if (_formKey.currentState!.validate()) {
          _saveData();
          context.push(AppRoutes.healthInfo);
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
                    color: AppColors.cardRedBg,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.shield_outlined,
                    color: AppColors.cardRedIcon,
                    size: 40,
                  ),
                ),
              ),
            const SizedBox(height: 32),

            AppTextField(
              label: "Contact Name",
              isRequired: true,
              controller: _nameController,
              hint: "Jane Doe",
              validator: (v) => (v == null || v.isEmpty) ? "Required" : null,
            ),
            const SizedBox(height: 24),
            
            AppTextField(
              label: "Contact Phone",
              isRequired: true,
              controller: _phoneController,
              hint: "+1 555-0124",
              keyboardType: TextInputType.phone,
              validator: (v) => (v == null || v.isEmpty) ? "Required" : null,
            ),
            const SizedBox(height: 24),

            AppDropdown<String>(
              label: "Relationship",
              value: state.emergencyRelationship.isNotEmpty ? state.emergencyRelationship : "Daughter",
              items: ["Daughter", "Son", "Spouse", "Friend", "Doctor", "Other"]
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (val) {
                if (val != null) {
                  ref.read(onboardingProvider.notifier).updateEmergencyContact(relationship: val);
                }
              },
            ),
            
            const SizedBox(height: 24),

            // Warning Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF9E6), // Light yellow
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFFFE082)), // Yellow border
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.info, color: Color(0xFF78909C), size: 20), // Blue-grey icon from screenshot approximation
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      "This contact will be notified if you skip medications or if emergency alerts are triggered",
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: const Color(0xFF5D4037), // Brownish text
                        height: 1.4
                      ),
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
