import 'package:muta_app/features/home/blocs/daily_challenge_bloc/daily_challenge_state.dart';
import 'package:muta_app/features/home/entities/daily_challenge.dart';
import 'package:muta_app/features/home/entities/weekly_challenge_entity.dart';

class ChallengeDto {
  final String id;
  final String title;
  final String goal;
  final int duration;
  final String durationUnit;
  final String type;
  final String difficulty;
  final List<TaskDto> tasks;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? startDate;
  final DateTime? endDate;
  final String status;
  final int streak;
  final int v;
  final int? weekCount;

  ChallengeDto({
    required this.id,
    required this.title,
    required this.weekCount,
    required this.goal,
    required this.duration,
    required this.durationUnit,
    required this.type,
    required this.difficulty,
    required this.tasks,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
    required this.endDate,
    required this.startDate,
    required this.status,
    required this.streak,
  });

  factory ChallengeDto.fromJson(Map<String, dynamic> json) {
    DateTime? endDate;
    DateTime? startDate;

    if (json['startDate'] != null) {
      startDate = DateTime.tryParse(json['startDate']);
    }
    if (json['endDate'] != null) {
      endDate = DateTime.tryParse(json['endDate']);
    }

    return ChallengeDto(
      id: json['_id'],
      title: json['title'],
      weekCount: json['weeklyCount'],
      goal: json['goal'],
      duration: json['duration'],
      durationUnit: json['durationUnit'],
      endDate: endDate,
      startDate: startDate,
      status: json['status'] ?? "in_progress",
      streak: json['streak'] ?? 5,
      type: json['type'],
      difficulty: json['difficulty'],
      tasks: (json['tasks'] as List).map((e) => TaskDto.fromJson(e)).toList(),
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      v: json['__v'],
    );
  }

  static List<ChallengeDto> toList(List json) {
    return json.map((chall) => ChallengeDto.fromJson(chall)).toList();
  }

  DailyChallengeEntity toDailyChallengeEntity() {
    return DailyChallengeEntity(
      date: updatedAt,
      id: id,
      difficulty: difficulty,
      durationInMinutes: duration,
      goal: goal,
      streak: streak,
      title: title,
      tasks:
          tasks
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

  WeeklyChallengeEntity toWeeklyChallengeEntity() {
    return WeeklyChallengeEntity(
      durationInMinutes: duration,
      difficulty: difficulty,
      endDay: endDate ?? DateTime.now().add(Duration(days: 7)),
      startDay: startDate ?? DateTime.now(),
      week: weekCount ?? 0,
      goal: goal,
      streak: streak,
      title: title,
      id: id,
      tasks:
          tasks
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

class TaskDto {
  final String id;
  final String buttonLabel;
  final String title;
  final String status;

  TaskDto({
    required this.id,
    required this.buttonLabel,
    required this.title,
    required this.status,
  });

  factory TaskDto.fromJson(Map<String, dynamic> json) {
    return TaskDto(
      id: json['_id'],
      status: json['status'],
      buttonLabel: json['buttonLabel'],
      title: json['title'],
    );
  }
}
