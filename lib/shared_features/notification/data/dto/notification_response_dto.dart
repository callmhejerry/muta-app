class NotificationResponseDto {
  final String id;
  final String title;
  final String description;
  final String time;
  final String? type;
  final bool isRead;
  final DateTime createdAt;

  NotificationResponseDto({
    required this.description,
    required this.id,
    required this.time,
    required this.type,
    required this.title,
    required this.isRead,
    required this.createdAt,
  });

  factory NotificationResponseDto.fromJson(Map<String, dynamic> json) {
    return NotificationResponseDto(
      type: json['type'],
      description: json['body'] ?? "",
      id: json['_id'],
      time: json['time'],
      isRead: json['isRead'] ?? false,
      title: json['title'],
      createdAt: DateTime.parse(json['createdAt']).toLocal(),
    );
  }

  static List<NotificationResponseDto> toList(List notifications) {
    return notifications
        .map((n) => NotificationResponseDto.fromJson(n))
        .toList();
  }
}
