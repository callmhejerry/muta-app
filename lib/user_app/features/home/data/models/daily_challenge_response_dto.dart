import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:muta_app/user_app/features/home/blocs/daily_challenge_bloc/daily_challenge_state.dart';
import 'package:muta_app/user_app/features/home/domain/entities/daily_challenge.dart';

part 'daily_challenge_response_dto.freezed.dart';
part 'daily_challenge_response_dto.g.dart';

@Freezed(toJson: false)
abstract class DailyChallengeResponseDto with _$DailyChallengeResponseDto {
  const DailyChallengeResponseDto._();

  const factory DailyChallengeResponseDto({
    DailyChallengeDto? dailyChallenge,
    required int dailyStreak,
    required int weeklyStreak,
  }) = _DailyChallengeResponseDto;

  factory DailyChallengeResponseDto.fromJson(Map<String, dynamic> json) =>
      _$DailyChallengeResponseDtoFromJson(json);

  static DailyChallengeResponseDto fromCustomJson(Map<String, dynamic> json) {
    dynamic dailyChallenge = json['dailyChallenge'];
    if (dailyChallenge is Map<String, dynamic> && dailyChallenge.isEmpty) {
      dailyChallenge = null;
    }
    return DailyChallengeResponseDto(
      dailyChallenge: dailyChallenge != null
          ? DailyChallengeDto.fromJson(json['dailyChallenge'])
          : null,
      dailyStreak: json['dailyStreak'] as int,
      weeklyStreak: json['weeklyStreak'] as int,
    );
  }

  DailyChallengeEntity? toEntity() {
    if (dailyChallenge == null) return null;
    return DailyChallengeEntity(
      date: DateTime.parse(dailyChallenge!.startDate).toLocal(),
      id: dailyChallenge!.id,
      difficulty: dailyChallenge!.difficulty,
      durationInMinutes: dailyChallenge!.duration,
      goal: dailyChallenge!.goal,
      streak: dailyStreak,
      title: dailyChallenge!.title,
      tasks: dailyChallenge!.tasks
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
abstract class DailyChallengeDto with _$DailyChallengeDto {
  const DailyChallengeDto._();

  const factory DailyChallengeDto({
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
    @JsonKey(name: '__v') required int v,
  }) = _DailyChallengeDto;

  factory DailyChallengeDto.fromJson(Map<String, dynamic> json) =>
      _$DailyChallengeDtoFromJson(json);
}

@Freezed(toJson: false)
abstract class TaskDto with _$TaskDto {
  const TaskDto._();

  const factory TaskDto({
    required String buttonLabel,
    required String title,
    required String status,
    @JsonKey(name: '_id') required String id,
  }) = _TaskDto;

  factory TaskDto.fromJson(Map<String, dynamic> json) =>
      _$TaskDtoFromJson(json);
}
