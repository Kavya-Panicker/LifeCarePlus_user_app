import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/presentation/widgets/app_text_field.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../widgets/onboarding_step_layout.dart';
import '../providers/onboarding_provider.dart';

class HealthInfoScreen extends ConsumerStatefulWidget {
  const HealthInfoScreen({super.key});

  @override
  ConsumerState<HealthInfoScreen> createState() => _HealthInfoScreenState();
}

class _HealthInfoScreenState extends ConsumerState<HealthInfoScreen> {
  late TextEditingController _otherController;

  final List<String> _conditions = [
    "Type 2 Diabetes",
    "Hypertension",
    "Heart Disease",
    "Arthritis",
    "High Cholesterol",
    "Asthma"
  ];

  @override
  void initState() {
    super.initState();
    final state = ref.read(onboardingProvider);
    _otherController = TextEditingController(text: state.otherConditions);
  }

  @override
  void dispose() {
    _otherController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(onboardingProvider);
    
    return OnboardingStepLayout(
      currentStep: 5,
      totalSteps: 6,
      title: "Health Information",
      subtitle: "Help us provide better care (Optional)",
      onBack: () {
        ref.read(onboardingProvider.notifier).updateOtherConditions(_otherController.text);
        context.pop();
      },
      onContinue: () {
        ref.read(onboardingProvider.notifier).updateOtherConditions(_otherController.text);
        context.push(AppRoutes.notificationPreferences);
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           Center(
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppColors.cardGreenBg, 
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.medical_services_outlined, // Or description/file icon
                  color: AppColors.cardGreenIcon,
                  size: 40,
                ),
              ),
            ),
          const SizedBox(height: 32),
          
          Text(
            "Do you have any of these conditions?",
            style: AppTextStyles.titleMedium,
          ),
          const SizedBox(height: 16),

          ..._conditions.map((condition) {
            final isSelected = state.selectedConditions.contains(condition);
            return Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: InkWell(
                onTap: () {
                  ref.read(onboardingProvider.notifier).toggleCondition(condition);
                },
                borderRadius: BorderRadius.circular(8),
                child: Row(
                  children: [
                    SizedBox(
                      height: 24,
                      width: 24,
                      child: Checkbox(
                        value: isSelected,
                        onChanged: (val) {
                          ref.read(onboardingProvider.notifier).toggleCondition(condition);
                        },
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      condition,
                      style: AppTextStyles.bodyLarge,
                    ),
                  ],
                ),
              ),
            );
          }).toList(),

          const SizedBox(height: 24),
          
          AppTextField(
            label: "Other Conditions (Optional)",
            controller: _otherController,
            hint: "64986455", // From screenshot example
          ),

          const SizedBox(height: 32),

          // Security Notice
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.cardBlueBg, // Light blue
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.cardBlueIcon.withOpacity(0.2)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.lock, color: Color(0xFFAFB42B), size: 20), // Gold/Yellow lock
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    "Your health information is encrypted and secure. You control who can access it.",
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: const Color(0xFF1A237E), // Dark Blue text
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
    );
  }
}
