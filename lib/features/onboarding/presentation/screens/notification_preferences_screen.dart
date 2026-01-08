import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../widgets/onboarding_step_layout.dart';
import '../providers/onboarding_provider.dart';

class NotificationPreferencesScreen extends ConsumerWidget {
  const NotificationPreferencesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(onboardingProvider);
    final notifier = ref.read(onboardingProvider.notifier);

    return OnboardingStepLayout(
      currentStep: 6,
      totalSteps: 6,
      title: "Notification Preferences",
      subtitle: "Customize how you want to stay informed",
      onBack: () {
        context.pop();
      },
      onContinue: () {
        // Complete Onboarding -> Go to Home
        // In a real app, we would save everything to backend/local storage here.
        context.go(AppRoutes.home);
      },
      child: Column(
        children: [
           Center(
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppColors.cardPurpleBg,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.smartphone_outlined, 
                  color: AppColors.cardPurpleIcon,
                  size: 40,
                ),
              ),
            ),
          const SizedBox(height: 32),

          _PreferenceCard(
            icon: Icons.notifications_none,
            title: "Medicine Reminders",
            subtitle: "Get notified when it's time to take your medication",
            value: state.medicineReminders,
            onChanged: (val) => notifier.updatePreferences(medicineReminders: val),
            iconColor: AppColors.cardBlueIcon, // Blue icon
          ),
          
          const SizedBox(height: 16),

          _PreferenceCard(
            icon: Icons.shield_outlined,
            title: "Emergency Location Sharing",
            subtitle: "Share your location with emergency contacts when needed",
            value: state.emergencyLocationSharing,
            onChanged: (val) => notifier.updatePreferences(emergencyLocationSharing: val),
            iconColor: AppColors.cardRedIcon, // Red icon
          ),

          const SizedBox(height: 16),

          _PreferenceCard(
            icon: Icons.people_outline,
            title: "Caretaker Alerts",
            subtitle: "Notify your caretaker about important health events",
            value: state.caretakerAlerts,
            onChanged: (val) => notifier.updatePreferences(caretakerAlerts: val),
            iconColor: AppColors.cardGreenIcon, // Green icon
          ),

           const SizedBox(height: 24),

           // All Set Card
           Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.cardGreenBg, // Light green
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.check, color: AppColors.success, size: 24),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "All Set!",
                        style: AppTextStyles.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "You can change these settings anytime in your account",
                        style: AppTextStyles.bodyMedium.copyWith(color: AppColors.success),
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
    );
  }
}

class _PreferenceCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;
  final Color iconColor;

  const _PreferenceCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: iconColor, size: 24),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.titleMedium),
                const SizedBox(height: 4),
                Text(subtitle, style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Transform.scale(
            scale: 0.8,
            child: Checkbox(
              value: value,
              onChanged: (val) => onChanged(val ?? false),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)), // Black box as per screenshot
              fillColor: MaterialStateProperty.resolveWith((states) {
                if (states.contains(MaterialState.selected)) {
                  return Colors.black; // Screenshot shows black check box
                }
                return null;
              }),
            ),
          ),
        ],
      ),
    );
  }
}
