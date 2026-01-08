import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../widgets/onboarding_step_layout.dart';
import '../providers/onboarding_provider.dart';

class RoleSelectionScreen extends ConsumerStatefulWidget {
  const RoleSelectionScreen({super.key});

  @override
  ConsumerState<RoleSelectionScreen> createState() => _RoleSelectionScreenState();
}

class _RoleSelectionScreenState extends ConsumerState<RoleSelectionScreen> {
  UserRole? _selectedRole;

  void _onContinue() {
    if (_selectedRole == null) return;
    ref.read(onboardingProvider.notifier).setUserRole(_selectedRole!);
    
    if (_selectedRole == UserRole.patient) {
      context.push(AppRoutes.personalInfo);
    } else {
      context.push(AppRoutes.caretakerDetails);
    }
  }

  @override
  Widget build(BuildContext context) {
    return OnboardingStepLayout(
      currentStep: 2,
      totalSteps: 6, // Assuming Patient flow as default max
      title: "How will you use the app?",
      subtitle: "Select the option that best describes you",
      onBack: () => context.pop(),
      onContinue: _onContinue,
      isContinueEnabled: _selectedRole != null,
      child: Column(
        children: [
          const SizedBox(height: 16),
          _buildRoleCard(
            role: UserRole.patient,
            icon: Icons.person_outline,
            title: "Patient",
            description: "I want to manage my medical records and health",
            isSelected: _selectedRole == UserRole.patient,
            onTap: () => setState(() => _selectedRole = UserRole.patient),
          ),
          const SizedBox(height: 16),
          _buildRoleCard(
            role: UserRole.caretaker,
            icon: Icons.shield_outlined,
            title: "Caretaker",
            description: "I manage healthcare for someone else",
            isSelected: _selectedRole == UserRole.caretaker,
            onTap: () => setState(() => _selectedRole = UserRole.caretaker),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildRoleCard({
    required UserRole role,
    required IconData icon,
    required String title,
    required String description,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.2),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  )
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  )
                ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary.withOpacity(0.1) : const Color(0xFFF5F5F5),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 32,
                color: isSelected ? AppColors.primary : AppColors.textSecondary,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.titleMedium.copyWith(
                      color: isSelected ? AppColors.primary : AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),
            if (isSelected)
              const Icon(Icons.check_circle, color: AppColors.primary)
            else
              const Icon(Icons.circle_outlined, color: AppColors.border),
          ],
        ),
      ),
    );
  }
}
