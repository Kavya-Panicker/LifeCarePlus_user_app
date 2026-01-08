import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/router/app_routes.dart';

class WelcomeScreen extends ConsumerWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header with Progress
              Row(
                children: [
                   Expanded(
                    child: Text(
                      "Step 1 of 6",
                      style: AppTextStyles.bodyMedium,
                    ),
                  ),
                   Text(
                    "15%",
                    style: AppTextStyles.bodyMedium,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              LinearProgressIndicator(
                value: 0.15,
                backgroundColor: AppColors.surface,
                color: Colors.black, // From design
                minHeight: 6,
                borderRadius: BorderRadius.circular(4),
              ),
               
              const SizedBox(height: 48),

              // Logo / Icon
              Center(
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: AppColors.cardBlueBg,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.favorite_border, // Simple heart icon
                    color: AppColors.cardBlueIcon,
                    size: 40,
                  ),
                ),
              ),
              
              const SizedBox(height: 24),
              
              Text(
                "Welcome to Health Monitor",
                style: AppTextStyles.headlineLarge,
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 8),
              
              Text(
                "Your comprehensive health companion designed specifically for seniors",
                style: AppTextStyles.bodyLarge.copyWith(color: AppColors.textSecondary),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 40),

              // GRID
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 1.4,
                  children: const [
                    _FeatureCard(
                      icon: Icons.watch_outlined, 
                      title: "Track vital signs", 
                      color: AppColors.cardBlueBg, 
                      iconColor: AppColors.cardBlueIcon
                    ),
                    _FeatureCard(
                      icon: Icons.notifications_none, 
                      title: "Medicine reminders", 
                      color: AppColors.cardGreenBg, 
                      iconColor: AppColors.cardGreenIcon
                    ),
                    _FeatureCard(
                      icon: Icons.calendar_today_outlined, 
                      title: "Manage appointments", 
                      color: AppColors.cardPurpleBg, 
                      iconColor: AppColors.cardPurpleIcon
                    ),
                    _FeatureCard(
                      icon: Icons.shield_outlined, 
                      title: "Emergency support", 
                      color: AppColors.cardRedBg, 
                      iconColor: AppColors.cardRedIcon
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),
              
              Text(
                "Let's set up your profile in just a few steps",
                style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 24),

              ElevatedButton(
                onPressed: () {
                  context.push(AppRoutes.roleSelection);
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text("Continue"),
                    SizedBox(width: 8),
                    Icon(Icons.chevron_right, size: 20),
                  ],
                ),
              ),
              
              const SizedBox(height: 16),
              
              Center(
                child: Text(
                  "Takes less than 2 minutes to complete",
                  style: AppTextStyles.bodySmall,
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;
  final Color iconColor;

  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.color,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: iconColor, size: 24),
          const SizedBox(height: 12),
          Text(
            title,
            style: AppTextStyles.titleMedium.copyWith(fontSize: 14),
          ),
        ],
      ),
    );
  }
}
