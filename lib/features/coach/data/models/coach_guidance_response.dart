class CoachGuidanceResponse {
  final String id;
  final String text;
  final String createdAt;
  final String updatedAt;
  final String status;

  CoachGuidanceResponse({
    required this.createdAt,
    required this.id,
    required this.status,
    required this.text,
    required this.updatedAt,
  });

  factory CoachGuidanceResponse.fromJson(Map<String, dynamic> json) {
    return CoachGuidanceResponse(
      createdAt: json['createdAt'],
      id: json['_id'],
      status: json['status'],
      text: json['text'],
      updatedAt: json['updatedAt'],
    );
  }

  static List<CoachGuidanceResponse> fromList(List guidance) {
    return guidance.map((g) => CoachGuidanceResponse.fromJson(g)).toList();
  }
}
