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
  final int v;

  ChallengeDto({
    required this.id,
    required this.title,
    required this.goal,
    required this.duration,
    required this.durationUnit,
    required this.type,
    required this.difficulty,
    required this.tasks,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory ChallengeDto.fromJson(Map<String, dynamic> json) {
    return ChallengeDto(
      id: json['_id'],
      title: json['title'],
      goal: json['goal'],
      duration: json['duration'],
      durationUnit: json['durationUnit'],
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
      difficulty: difficulty,
      durationInMinutes: duration,
      goal: goal,
      streak: 5,
      title: title,
      tasks:
          tasks
              .map(
                (t) => ChallengeTaskEntity(
                  buttonTitle: t.buttonLabel,
                  title: t.title,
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
      endDay: DateTime.now().add(Duration(days: 7)),
      startDay: DateTime.now(),
      week: 2,
      goal: goal,
      streak: 5,
      title: title,
      tasks:
          tasks
              .map(
                (t) => ChallengeTaskEntity(
                  buttonTitle: t.buttonLabel,
                  title: t.title,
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

  TaskDto({required this.id, required this.buttonLabel, required this.title});

  factory TaskDto.fromJson(Map<String, dynamic> json) {
    return TaskDto(
      id: json['_id'],
      buttonLabel: json['buttonLabel'],
      title: json['title'],
    );
  }
}
