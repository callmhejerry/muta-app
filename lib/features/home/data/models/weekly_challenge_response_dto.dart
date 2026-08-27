import 'package:json_annotation/json_annotation.dart';
import 'package:muta_app/features/home/blocs/daily_challenge_bloc/daily_challenge_state.dart';
import 'package:muta_app/features/home/domain/entities/daily_challenge.dart';
import 'package:muta_app/features/home/domain/entities/weekly_challenge_entity.dart';
import 'package:muta_app/features/home/data/models/daily_challenge_response_dto.dart';

part 'weekly_challenge_response_dto.g.dart';

@JsonSerializable(createToJson: false)
class WeeklyChallengeResponseDto {
  final WeeklyChallengeDto? weeklyChallenge;
  final int dailyStreak;
  final int weeklyStreak;

  WeeklyChallengeResponseDto({
    required this.weeklyChallenge,
    required this.dailyStreak,
    required this.weeklyStreak,
  });

  factory WeeklyChallengeResponseDto.fromJson(Map<String, dynamic> json) {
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

@JsonSerializable(createToJson: false)
class WeeklyChallengeDto {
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
  final String endDate;
  final int weeklyCount;
  @JsonKey(name: '__v')
  final int v;

  WeeklyChallengeDto({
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
    required this.endDate,
    required this.weeklyCount,
    required this.v,
  });

  factory WeeklyChallengeDto.fromJson(Map<String, dynamic> json) => _$WeeklyChallengeDtoFromJson(json);
}
