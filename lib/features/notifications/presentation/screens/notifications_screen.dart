import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../data/models/notification_model.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy notifications data
    final List<NotificationModel> notifications = [
      NotificationModel(
        id: '1',
        title: 'Emergency Health Alert',
        description: 'Sudden spike in heart rate detected. Please check your vitals or contact your doctor.',
        timestamp: DateTime.now().subtract(const Duration(minutes: 15)),
        type: NotificationType.emergency,
      ),
      NotificationModel(
        id: '2',
        title: 'New Medical Report',
        description: 'Your Blood Test results from City General Hospital are now available to view.',
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        type: NotificationType.report,
      ),
      NotificationModel(
        id: '3',
        title: 'Appointment Reminder',
        description: 'Your session with Dr. Sarah Smith is scheduled for tomorrow at 10:00 AM.',
        timestamp: DateTime.now().subtract(const Duration(hours: 5)),
        type: NotificationType.appointment,
      ),
      NotificationModel(
        id: '4',
        title: 'New Health Article',
        description: 'Read our latest guide: "Managing Hypertension Through Diet and Lifestyle".',
        timestamp: DateTime.now().subtract(const Duration(days: 1)),
        type: NotificationType.education,
      ),
      NotificationModel(
        id: '5',
        title: 'Medicine Reminder',
        description: 'Time for your Metformin 500mg dose. Stay healthy!',
        timestamp: DateTime.now().subtract(const Duration(days: 1, hours: 2)),
        type: NotificationType.medicine,
        isRead: true,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text('Mark all as read'),
          ),
        ],
      ),
      body: notifications.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.notifications_off_outlined, size: 64, color: AppColors.textSecondary.withOpacity(0.5)),
                  const SizedBox(height: 16),
                  Text('No notifications yet', style: AppTextStyles.titleMedium.copyWith(color: AppColors.textSecondary)),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: notifications.length,
              itemBuilder: (context, index) {
                return _NotificationTile(notification: notifications[index]);
              },
            ),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  final NotificationModel notification;

  const _NotificationTile({required this.notification});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: notification.isRead 
            ? Theme.of(context).cardTheme.color 
            : (notification.type == NotificationType.emergency 
                ? AppColors.error.withOpacity(0.05) 
                : AppColors.primary.withOpacity(0.03)),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: notification.isRead 
              ? Theme.of(context).dividerColor.withOpacity(0.5) 
              : (notification.type == NotificationType.emergency 
                  ? AppColors.error.withOpacity(0.2) 
                  : AppColors.primary.withOpacity(0.1)),
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: notification.color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(notification.icon, color: notification.color, size: 24),
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                notification.title,
                style: AppTextStyles.titleMedium.copyWith(
                  fontWeight: notification.isRead ? FontWeight.w500 : FontWeight.bold,
                  fontSize: 15,
                ),
              ),
            ),
            Text(
              _formatTimestamp(notification.timestamp),
              style: AppTextStyles.bodySmall.copyWith(fontSize: 11),
            ),
          ],
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Text(
            notification.description,
            style: AppTextStyles.bodySmall.copyWith(
              color: notification.isRead ? AppColors.textSecondary : AppColors.textPrimary,
              height: 1.4,
            ),
          ),
        ),
        onTap: () {
          // Handle tap based on type
        },
      ),
    );
  }

  String _formatTimestamp(DateTime dt) {
    final now = DateTime.now();
    final difference = now.difference(dt);

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else {
      return DateFormat('MMM d').format(dt);
    }
  }
}
