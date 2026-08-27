import 'package:json_annotation/json_annotation.dart';
import 'package:muta_app/features/home/data/models/daily_challenge_response_dto.dart';

part 'challenge_result_dto.g.dart';

@JsonSerializable(createToJson: false)
class ChallengeResultDto {
  final String status;
  final int streak;
  final int weeklyStreak;
  final int dailyStreak;
  final List<TaskDto> tasks;

  ChallengeResultDto({
    required this.status,
    required this.streak,
    required this.tasks,
    required this.dailyStreak,
    required this.weeklyStreak,
  });

  factory ChallengeResultDto.fromJson(Map<String, dynamic> json) {
    final challenge = json['challengeAction'];
    return ChallengeResultDto(
      status: challenge['status'],
      streak: challenge['streak'],
      dailyStreak: json['dailyStreak'],
      weeklyStreak: json['weeklyStreak'],
      tasks: (challenge['tasks'] as List)
          .map((e) => TaskDto.fromJson(e))
          .toList(),
    );
  }
}
