import 'package:flutter/material.dart';

class NotificationEntity extends ChangeNotifier {
  final String id;
  final String title;
  final String description;
  final String time;
  bool isRead;

  NotificationEntity({
    required this.description,
    required this.isRead,
    required this.time,
    required this.title,
    required this.id,
  });

  void markAsRead() {
    isRead = true;
    notifyListeners();
  }

  NotificationEntity copyWith({bool? isRead}) {
    return NotificationEntity(
      description: description,
      isRead: isRead ?? this.isRead,
      time: time,
      title: title,
      id: id,
    );
  }
}
