import 'package:muta_app/features/home/blocs/daily_challenge_bloc/daily_challenge_state.dart';
import 'package:muta_app/features/home/entities/daily_challenge.dart';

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
      dailyChallenge:
          dailyChallenge != null
              ? DailyChallengeDto.fromJson(json['dailyChallenge'])
              : null,
      dailyStreak: json['dailyStreak'] as int,
      weeklyStreak: json['weeklyStreak'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'dailyChallenge': dailyChallenge?.toJson(),
      'dailyStreak': dailyStreak,
      'weeklyStreak': weeklyStreak,
    };
  }

  DailyChallengeEntity? toDailyChallengeEntity() {
    if (dailyChallenge == null) return null;
    return DailyChallengeEntity(
      date: DateTime.parse(dailyChallenge!.startDate).toLocal(),
      id: dailyChallenge!.id,
      difficulty: dailyChallenge!.difficulty,
      durationInMinutes: dailyChallenge!.duration,
      goal: dailyChallenge!.goal,
      streak: dailyStreak,
      title: dailyChallenge!.title,
      tasks:
          dailyChallenge!.tasks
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

class DailyChallengeDto {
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

  factory DailyChallengeDto.fromJson(Map<String, dynamic> json) {
    return DailyChallengeDto(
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
