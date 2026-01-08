import 'package:flutter/material.dart';

enum NotificationType {
  report,
  emergency,
  education,
  appointment,
  medicine,
}

class NotificationModel {
  final String id;
  final String title;
  final String description;
  final DateTime timestamp;
  final NotificationType type;
  final bool isRead;

  NotificationModel({
    required this.id,
    required this.title,
    required this.description,
    required this.timestamp,
    required this.type,
    this.isRead = false,
  });

  IconData get icon {
    switch (type) {
      case NotificationType.report:
        return Icons.receipt_long;
      case NotificationType.emergency:
        return Icons.emergency;
      case NotificationType.education:
        return Icons.school;
      case NotificationType.appointment:
        return Icons.calendar_today;
      case NotificationType.medicine:
        return Icons.medication;
    }
  }

  Color get color {
    switch (type) {
      case NotificationType.report:
        return Colors.blue;
      case NotificationType.emergency:
        return Colors.red;
      case NotificationType.education:
        return Colors.green;
      case NotificationType.appointment:
        return Colors.orange;
      case NotificationType.medicine:
        return Colors.purple;
    }
  }
}
