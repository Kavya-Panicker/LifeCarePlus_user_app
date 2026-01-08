import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class OnboardingStepLayout extends StatelessWidget {
  final int currentStep;
  final int totalSteps;
  final String title;
  final String subtitle;
  final Widget child;
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final bool isContinueEnabled;
  final String? ctaText;

  const OnboardingStepLayout({
    super.key,
    required this.currentStep,
    required this.totalSteps,
    required this.title,
    required this.subtitle,
    required this.child,
    required this.onContinue,
    required this.onBack,
    this.isContinueEnabled = true,
    this.ctaText,
  });

  @override
  Widget build(BuildContext context) {
    final progress = currentStep / totalSteps;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   Row(
                    children: [
                       Expanded(
                        child: Text(
                          "Step $currentStep of $totalSteps",
                          style: AppTextStyles.bodyMedium,
                        ),
                      ),
                       Text(
                        "${(progress * 100).toInt()}%",
                        style: AppTextStyles.bodyMedium,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  
                  // Progress Bar
                  Stack(
                    children: [
                      Container(
                        height: 6,
                        decoration: BoxDecoration(
                          color: AppColors.surface, // Light grey bg
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      FractionallySizedBox(
                        widthFactor: progress,
                        child: Container(
                          height: 6,
                          decoration: BoxDecoration(
                            color: Colors.black, // Active color
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 32),
                  
                  Center(
                    child: Column(
                      children: [
                        // Icon would go here if passed, but the layout varies slightly per screen with icons.
                        // Assuming the child handles the icon if needed, or we add an icon parameter.
                        // Screen 2 has a blue user icon. Screen 3 red shield.
                        // So I'll just let the child handle the icon/content area primarily, 
                        // BUT looking at the screenshots, the Title/Subtitle is consistently center below the icon.
                        // Let's keep it flexible. I'll put Title/Subtitle here effectively.
                        Text(
                          title,
                          style: AppTextStyles.headlineLarge,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          subtitle,
                          style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: child,
              ),
            ),
            
            // Bottom Buttons
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: onBack,
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 56),
                        side: const BorderSide(color: AppColors.border),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        textStyle: AppTextStyles.titleMedium,
                        foregroundColor: AppColors.textPrimary,
                      ),
                      child: const Text("Back"),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: isContinueEnabled ? onContinue : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isContinueEnabled ? AppColors.buttonPrimary : AppColors.textSecondary,
                        minimumSize: const Size(double.infinity, 56),
                         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(ctaText ?? "Continue"),
                          if (ctaText == null) ...[
                            const SizedBox(width: 8),
                            const Icon(Icons.chevron_right, size: 20, color: Colors.white,),
                          ],
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
