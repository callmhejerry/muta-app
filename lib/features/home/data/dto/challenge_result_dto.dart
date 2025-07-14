import 'package:muta_app/features/home/data/dto/daily_challenge_response_dto.dart';

class ChallengeResultDto {
  final String status;
  final int streak;
  final List<TaskDto> tasks;

  ChallengeResultDto({
    required this.status,
    required this.streak,
    required this.tasks,
  });

  factory ChallengeResultDto.fromJson(Map<String, dynamic> json) {
    return ChallengeResultDto(
      status: json['status'],
      streak: json['streak'],
      tasks: (json['tasks'] as List).map((e) => TaskDto.fromJson(e)).toList(),
    );
  }
}
