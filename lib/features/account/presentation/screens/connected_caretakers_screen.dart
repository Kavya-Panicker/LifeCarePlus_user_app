import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../features/onboarding/presentation/providers/onboarding_provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class ConnectedCaretakersScreen extends ConsumerWidget {
  const ConnectedCaretakersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final caretakers = ref.watch(onboardingProvider).caretakers;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Connected Caretakers'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: caretakers.isEmpty 
        ? Center(child: Text("No caretakers linked", style: AppTextStyles.bodyMedium))
        : ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: caretakers.length,
            itemBuilder: (context, index) {
              final caretaker = caretakers[index];
              return _buildCaretakerCard(
                context,
                name: caretaker.name,
                relation: caretaker.relation,
                phone: caretaker.phone,
                isPrimary: index == 0,
              );
            },
          ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {}, // TODO: Navigate to add caretaker
        label: const Text("Add Caretaker"),
        icon: const Icon(Icons.add),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
    );
  }

  Widget _buildCaretakerCard(
    BuildContext context, {
    required String name,
    required String relation,
    required String phone,
    required bool isPrimary,
  }) {
    // Handling Dark Mode text colors via Theme logic or context
    final textColor = Theme.of(context).textTheme.bodyLarge?.color ?? AppColors.textPrimary;
    final subTextColor = Theme.of(context).textTheme.bodySmall?.color ?? AppColors.textSecondary;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: AppColors.cardBlueBg,
                  child: Text(
                    name[0],
                    style: const TextStyle(color: AppColors.cardBlueIcon, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: AppTextStyles.titleMedium.copyWith(color: textColor),
                      ),
                      Text(
                        relation,
                        style: AppTextStyles.bodySmall.copyWith(color: subTextColor),
                      ),
                    ],
                  ),
                ),
                if (isPrimary)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.cardGreenBg,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      "Primary",
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: AppColors.cardGreenIcon,
                      ),
                    ),
                  ),
              ],
            ),
            const Divider(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.phone_outlined, size: 16, color: subTextColor),
                    const SizedBox(width: 8),
                    Text(phone, style: AppTextStyles.bodyMedium.copyWith(color: textColor)),
                  ],
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text("View Details"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
