class NotificationResponseDto {
  final String id;
  final String title;
  final String description;
  final String time;

  NotificationResponseDto({
    required this.description,
    required this.id,
    required this.time,
    required this.title,
  });

  factory NotificationResponseDto.fromJson(Map<String, dynamic> json) {
    return NotificationResponseDto(
      description: json['description'] ?? "",
      id: json['id'],
      time: json['time'],
      title: json['title'],
    );
  }

  static List<NotificationResponseDto> toList(List notifications) {
    return notifications
        .map((n) => NotificationResponseDto.fromJson(n))
        .toList();
  }
}
