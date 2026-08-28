import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:muta_app/user_app/features/home/blocs/daily_challenge_bloc/daily_challenge_state.dart';
import 'package:muta_app/user_app/features/home/domain/entities/daily_challenge.dart';
import 'package:muta_app/user_app/features/home/domain/entities/weekly_challenge_entity.dart';
import 'package:muta_app/user_app/features/home/data/models/daily_challenge_response_dto.dart';

part 'weekly_challenge_response_dto.freezed.dart';
part 'weekly_challenge_response_dto.g.dart';

@Freezed(toJson: false)
abstract class WeeklyChallengeResponseDto with _$WeeklyChallengeResponseDto {
  const WeeklyChallengeResponseDto._();

  const factory WeeklyChallengeResponseDto({
    WeeklyChallengeDto? weeklyChallenge,
    required int dailyStreak,
    required int weeklyStreak,
  }) = _WeeklyChallengeResponseDto;

  factory WeeklyChallengeResponseDto.fromJson(Map<String, dynamic> json) =>
      _$WeeklyChallengeResponseDtoFromJson(json);

  static WeeklyChallengeResponseDto fromCustomJson(Map<String, dynamic> json) {
    dynamic weeklyChallenge = json['weeklyChallenge'];
    if (weeklyChallenge is Map<String, dynamic> && weeklyChallenge.isEmpty) {
      weeklyChallenge = null;
    }
    return WeeklyChallengeResponseDto(
      weeklyChallenge: weeklyChallenge != null
          ? WeeklyChallengeDto.fromJson(json['weeklyChallenge'])
          : null,
      dailyStreak: json['dailyStreak'] as int,
      weeklyStreak: json['weeklyStreak'] as int,
    );
  }

  WeeklyChallengeEntity? toEntity() {
    if (weeklyChallenge == null) return null;
    return WeeklyChallengeEntity(
      durationInMinutes: weeklyChallenge!.duration,
      difficulty: weeklyChallenge!.difficulty,
      endDay:
          DateTime.tryParse(weeklyChallenge!.endDate) ??
          DateTime.now().add(const Duration(days: 7)),
      startDay: DateTime.tryParse(weeklyChallenge!.startDate) ?? DateTime.now(),
      week: weeklyChallenge!.weeklyCount,
      goal: weeklyChallenge!.goal,
      streak: weeklyStreak,
      title: weeklyChallenge!.title,
      id: weeklyChallenge!.id,
      tasks: weeklyChallenge!.tasks
          .map(
            (t) => ChallengeTaskEntity(
              buttonTitle: t.buttonLabel,
              title: t.title,
              id: t.id,
              status: t.status == "completed"
                  ? ChallengeTaskEntityStatus.done
                  : ChallengeTaskEntityStatus.none,
            ),
          )
          .toList(),
      challengeStatus: ChallengeStatus.notStarted,
    );
  }
}

@Freezed(toJson: false)
abstract class WeeklyChallengeDto with _$WeeklyChallengeDto {
  const WeeklyChallengeDto._();

  const factory WeeklyChallengeDto({
    required String status,
    @JsonKey(name: '_id') required String id,
    required String title,
    required String goal,
    required int duration,
    required String durationUnit,
    required String type,
    required String difficulty,
    required List<TaskDto> tasks,
    required String startDate,
    required String createdAt,
    required String updatedAt,
    required String endDate,
    required int weeklyCount,
    @JsonKey(name: '__v') required int v,
  }) = _WeeklyChallengeDto;

  factory WeeklyChallengeDto.fromJson(Map<String, dynamic> json) =>
      _$WeeklyChallengeDtoFromJson(json);
}
