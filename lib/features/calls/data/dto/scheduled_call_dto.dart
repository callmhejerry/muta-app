class ScheduledCallDto {
  final String id;
  final String coachId;
  final String userId;
  final String callDate;
  final String startTime;
  final String endTime;
  final String callType;
  final String? description;
  final String status;
  final String createdAt;
  final String updatedAt;

  ScheduledCallDto({
    required this.callDate,
    required this.callType,
    required this.coachId,
    required this.createdAt,
    required this.description,
    required this.endTime,
    required this.id,
    required this.startTime,
    required this.status,
    required this.updatedAt,
    required this.userId,
  });

  factory ScheduledCallDto.fromJson(Map<String, dynamic> json) {
    return ScheduledCallDto(
      callDate: json['callDate'],
      callType: json['callType'],
      coachId: json['coachId'],
      createdAt: json['createdAt'],
      description: json['description'],
      endTime: json['endTime'],
      id: json['_id'],
      startTime: json['startTime'],
      status: json['status'],
      updatedAt: json['updatedAt'],
      userId: json['userId'],
    );
  }

  static List<ScheduledCallDto> fromlist(List calls) {
    return calls.map((call) => ScheduledCallDto.fromJson(call)).toList();
  }
}
