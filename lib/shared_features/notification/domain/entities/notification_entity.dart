import 'package:flutter/material.dart';

enum NotificationType { streak, weight, gift, coach, challenge, system }

class NotificationEntity extends ChangeNotifier {
  final String id;
  final String title;
  final String description;
  final DateTime createdAt;
  final NotificationType type;
  bool isRead;

  NotificationEntity({
    required this.description,
    required this.isRead,
    required this.createdAt,
    required this.title,
    required this.id,
    required this.type,
  });

  void markAsRead() {
    isRead = true;
    notifyListeners();
  }

  void markAsUnRead() {
    isRead = false;
    notifyListeners();
  }

  NotificationEntity copyWith({bool? isRead}) {
    return NotificationEntity(
      description: description,
      isRead: isRead ?? this.isRead,
      createdAt: createdAt,
      title: title,
      type: type,
      id: id,
    );
  }
}
