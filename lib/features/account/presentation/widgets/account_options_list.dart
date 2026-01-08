import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class AccountOptionsList extends StatelessWidget {
  const AccountOptionsList({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildOptionTile(
            context,
            Icons.person_outline, 
            'Personal Information',
            onTap: () => context.go('${AppRoutes.account}/${AppRoutes.personalDetails}'),
          ),
          _buildDivider(),
          _buildOptionTile(
            context, 
            Icons.people_outline, 
            'Connected Caretakers', 
            badgeCount: 2,
            onTap: () => context.go('${AppRoutes.account}/${AppRoutes.connectedCaretakers}'),
          ),
          _buildDivider(),
          _buildOptionTile(
            context, 
            Icons.watch_outlined, 
            'Linked Devices', 
            badgeCount: 2,
            onTap: () => context.go('${AppRoutes.account}/${AppRoutes.linkedDevices}'),
          ),
          _buildDivider(),
          _buildOptionTile(
            context, 
            Icons.shield_outlined, 
            'Privacy & Consent',
            onTap: () => context.go('${AppRoutes.account}/${AppRoutes.privacyConsent}'),
          ),
          _buildDivider(),
          _buildOptionTile(
            context, 
            Icons.description_outlined, 
            'Medical Identity',
            onTap: () => context.go('${AppRoutes.account}/${AppRoutes.medicalIdentity}'),
          ),
          _buildDivider(),
          _buildOptionTile(
            context, 
            Icons.favorite_outline, 
            'Insurance Information',
            onTap: () => context.go('${AppRoutes.account}/${AppRoutes.insuranceInfo}'),
          ),
          _buildDivider(),
          _buildOptionTile(
            context, 
            Icons.settings_outlined, 
            'App Settings',
            onTap: () => context.go('${AppRoutes.account}/${AppRoutes.settings}'),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return const Divider(height: 1, thickness: 1, color: AppColors.divider);
  }

  Widget _buildOptionTile(
    BuildContext context, 
    IconData icon, 
    String title, {
    int? badgeCount,
    VoidCallback? onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).iconTheme.color ?? AppColors.textSecondary, size: 22),
      title: Text(
        title,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (badgeCount != null)
            Container(
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF333333) : const Color(0xFFF0F0F0),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                badgeCount.toString(),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ),
          Icon(Icons.chevron_right, color: Theme.of(context).iconTheme.color ?? AppColors.textSecondary, size: 20),
        ],
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      onTap: onTap,
    );
  }
}
