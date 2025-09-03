import 'package:muta_app/features/home/blocs/daily_challenge_bloc/daily_challenge_state.dart';
import 'package:muta_app/features/home/entities/daily_challenge.dart';
import 'package:muta_app/features/home/entities/weekly_challenge_entity.dart';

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
      weeklyChallenge:
          weeklyChallenge != null
              ? WeeklyChallengeDto.fromJson(json['weeklyChallenge'])
              : null,
      dailyStreak: json['dailyStreak'] as int,
      weeklyStreak: json['weeklyStreak'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'weeklyChallenge': weeklyChallenge?.toJson(),
      'dailyStreak': dailyStreak,
      'weeklyStreak': weeklyStreak,
    };
  }

  WeeklyChallengeEntity? toWeeklyChallengeEntity() {
    if (weeklyChallenge == null) return null;
    return WeeklyChallengeEntity(
      durationInMinutes: weeklyChallenge!.duration,
      difficulty: weeklyChallenge!.difficulty,
      endDay:
          DateTime.tryParse(weeklyChallenge!.endDate) ??
          DateTime.now().add(Duration(days: 7)),
      startDay: DateTime.tryParse(weeklyChallenge!.startDate) ?? DateTime.now(),
      week: weeklyChallenge!.weeklyCount,
      goal: weeklyChallenge!.goal,
      streak: weeklyStreak,
      title: weeklyChallenge!.title,
      id: weeklyChallenge!.id,
      tasks:
          weeklyChallenge!.tasks
              .map(
                (t) => ChallengeTaskEntity(
                  buttonTitle: t.buttonLabel,
                  title: t.title,
                  id: t.id,
                  status:
                      t.status == "completed"
                          ? ChallengeTaskEntityStatus.done
                          : ChallengeTaskEntityStatus.none,
                ),
              )
              .toList(),
      challengeStatus: ChallengeStatus.notStarted,
    );
  }
}

class WeeklyChallengeDto {
  final String status;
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

  factory WeeklyChallengeDto.fromJson(Map<String, dynamic> json) {
    return WeeklyChallengeDto(
      status: json['status'] as String,
      id: json['_id'] as String,
      title: json['title'] as String,
      goal: json['goal'] as String,
      duration: json['duration'] as int,
      durationUnit: json['durationUnit'] as String,
      type: json['type'] as String,
      difficulty: json['difficulty'] as String,
      tasks:
          (json['tasks'] as List)
              .map((e) => TaskDto.fromJson(e as Map<String, dynamic>))
              .toList(),
      startDate: json['startDate'] as String,
      createdAt: json['createdAt'] as String,
      updatedAt: json['updatedAt'] as String,
      endDate: json['endDate'] as String,
      weeklyCount: json['weeklyCount'] as int,
      v: json['__v'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      '_id': id,
      'title': title,
      'goal': goal,
      'duration': duration,
      'durationUnit': durationUnit,
      'type': type,
      'difficulty': difficulty,
      'tasks': tasks.map((e) => e.toJson()).toList(),
      'startDate': startDate,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'endDate': endDate,
      'weeklyCount': weeklyCount,
      '__v': v,
    };
  }
}

class TaskDto {
  final String buttonLabel;
  final String title;
  final String status;
  final String id;

  TaskDto({
    required this.buttonLabel,
    required this.title,
    required this.status,
    required this.id,
  });

  factory TaskDto.fromJson(Map<String, dynamic> json) {
    return TaskDto(
      buttonLabel: json['buttonLabel'] as String,
      title: json['title'] as String,
      status: json['status'] as String,
      id: json['_id'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'buttonLabel': buttonLabel,
      'title': title,
      'status': status,
      '_id': id,
    };
  }
}
