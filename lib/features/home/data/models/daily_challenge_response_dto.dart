import 'package:json_annotation/json_annotation.dart';
import 'package:muta_app/features/home/blocs/daily_challenge_bloc/daily_challenge_state.dart';
import 'package:muta_app/features/home/domain/entities/daily_challenge.dart';

part 'daily_challenge_response_dto.g.dart';

@JsonSerializable(createToJson: false)
class DailyChallengeResponseDto {
  final DailyChallengeDto? dailyChallenge;
  final int dailyStreak;
  final int weeklyStreak;

  DailyChallengeResponseDto({
    required this.dailyChallenge,
    required this.dailyStreak,
    required this.weeklyStreak,
  });

  factory DailyChallengeResponseDto.fromJson(Map<String, dynamic> json) {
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

@JsonSerializable(createToJson: false)
class DailyChallengeDto {
  final String status;
  @JsonKey(name: '_id')
  final String id;
  final String title;
  final String goal;
  final int duration;
  final String durationUnit;
  final String type;
  final String difficulty;
  final List<TaskDto> tasks;
  final String startDate;
  final String createdAt;
  final String updatedAt;
  @JsonKey(name: '__v')
  final int v;

  DailyChallengeDto({
    required this.status,
    required this.id,
    required this.title,
    required this.goal,
    required this.duration,
    required this.durationUnit,
    required this.type,
    required this.difficulty,
    required this.tasks,
    required this.startDate,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory DailyChallengeDto.fromJson(Map<String, dynamic> json) => _$DailyChallengeDtoFromJson(json);
}

@JsonSerializable(createToJson: false)
class TaskDto {
  final String buttonLabel;
  final String title;
  final String status;
  @JsonKey(name: '_id')
  final String id;

  TaskDto({
    required this.buttonLabel,
    required this.title,
    required this.status,
    required this.id,
  });

  factory TaskDto.fromJson(Map<String, dynamic> json) => _$TaskDtoFromJson(json);
}
