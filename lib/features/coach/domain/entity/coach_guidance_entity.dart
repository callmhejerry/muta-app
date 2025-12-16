class CoachGuidanceEntity {
  final String id;
  final String text;
  final String status;
  final DateTime createdAt;

  CoachGuidanceEntity({
    required this.createdAt,
    required this.id,
    required this.status,
    required this.text,
  });
}
