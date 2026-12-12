import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:muta_app/user_app/features/home/data/models/daily_challenge_response_dto.dart';

part 'challenge_result_dto.freezed.dart';
part 'challenge_result_dto.g.dart';

@Freezed(toJson: false)
abstract class ChallengeResultDto with _$ChallengeResultDto {
  const ChallengeResultDto._();

  const factory ChallengeResultDto({
    required String status,
    required int streak,
    required int dailyStreak,
    required int weeklyStreak,
    required List<TaskDto> tasks,
  }) = _ChallengeResultDto;

  factory ChallengeResultDto.fromJson(Map<String, dynamic> json) =>
      _$ChallengeResultDtoFromJson(json);

  static ChallengeResultDto fromCustomJson(Map<String, dynamic> json) {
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
