import 'package:equatable/equatable.dart';

class NotificationEntity extends Equatable {
  final String id;
  final String title;
  final String description;
  final String time;
  final bool isRead;

  const NotificationEntity({
    required this.description,
    required this.isRead,
    required this.time,
    required this.title,
    required this.id,
  });

  @override
  List<Object?> get props => [id];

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
