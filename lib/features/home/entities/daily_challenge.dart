import 'package:flutter/widgets.dart';
import 'package:muta_app/features/home/blocs/daily_challenge_bloc/daily_challenge_state.dart';

enum ChallengeTaskEntityStatus {
  none,
  done,
  notDone,
  loading;

  String toJson() {
    return name;
  }

  static ChallengeTaskEntityStatus fromJson(String json) {
    switch (json) {
      case 'none':
        return ChallengeTaskEntityStatus.none;
      case 'done':
        return ChallengeTaskEntityStatus.done;
      case 'notDone':
        return ChallengeTaskEntityStatus.notDone;
      case 'loading':
        return ChallengeTaskEntityStatus.loading;
      default:
        return ChallengeTaskEntityStatus.none;
    }
  }
}

class ChallengeTaskEntity extends ChangeNotifier {
  final String title;
  final String buttonTitle;
  final String id;
  ChallengeTaskEntityStatus status;
  ChallengeTaskEntity({
    required this.buttonTitle,
    required this.title,
    required this.id,
    required this.status,
  });

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'buttonTitle': buttonTitle,
      'id': id,
      'status': status.toJson(),
    };
  }

  factory ChallengeTaskEntity.fromJson(Map<String, dynamic> json) {
    return ChallengeTaskEntity(
      buttonTitle: json['buttonTitle'],
      title: json['title'],
      id: json['id'],
      status:
          json['status'] == null
              ? ChallengeTaskEntityStatus.none
              : ChallengeTaskEntityStatus.fromJson(json['status']),
    );
  }

  static List<ChallengeTaskEntity> toList(List tasks) {
    return tasks.map((t) => ChallengeTaskEntity.fromJson(t)).toList();
  }

  void changeStatus(ChallengeTaskEntityStatus status) {
    this.status = status;
    notifyListeners();
  }
}

class DailyChallengeEntity {
  final DateTime date;
  final int streak;
  final String title;
  final String goal;
  final int durationInMinutes;
  final String difficulty;
  final List<ChallengeTaskEntity> tasks;
  final ChallengeStatus challengeStatus;
  final String id;

  DailyChallengeEntity({
    required this.date,
    required this.difficulty,
    required this.durationInMinutes,
    required this.goal,
    required this.streak,
    required this.title,
    required this.id,
    required this.tasks,
    required this.challengeStatus,
  });

  factory DailyChallengeEntity.fromJson(Map<String, dynamic> json) {
    return DailyChallengeEntity(
      id: json['id'] ?? "",
      date: DateTime.parse(json['date']).toLocal(),
      difficulty: json['difficulty'],
      durationInMinutes: json['durationInMinutes'],
      goal: json['goal'],
      streak: json['streak'],
      title: json['title'],

      tasks: ChallengeTaskEntity.toList(json['tasks']),
      challengeStatus: ChallengeStatus.fromJson(json['challengeStatus']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'date': date.toIso8601String(),
      'difficulty': difficulty,
      'durationInMinutes': durationInMinutes,
      'goal': goal,
      'streak': streak,
      'title': title,
      'tasks': tasks.map((task) => task.toJson()).toList(),
      'challengeStatus': challengeStatus.toJson(),
      'id': id,
    };
  }

  DailyChallengeEntity copyWith({
    List<ChallengeTaskEntity>? tasks,
    int? streak,
  }) {
    return DailyChallengeEntity(
      date: date,
      difficulty: difficulty,
      durationInMinutes: durationInMinutes,
      goal: goal,
      streak: streak ?? this.streak,
      title: title,
      id: id,
      tasks: tasks ?? this.tasks,
      challengeStatus: challengeStatus,
    );
  }

  static DailyChallengeEntity sample = DailyChallengeEntity(
    date: DateTime.now(),
    difficulty: "Hard",
    id: "12345",
    durationInMinutes: 1,
    goal: "Complete 25-Min Core Burner workout + log your weight",
    streak: 7,
    title: "Bulgarian Lunges",
    tasks: [
      ChallengeTaskEntity(
        buttonTitle: "Mark as done",
        id: "1234",
        status: ChallengeTaskEntityStatus.none,
        title: 'Drink water for 10 mins',
      ),
      ChallengeTaskEntity(
        buttonTitle: "Mark as done",
        title: 'Take 5 mins nap',
        status: ChallengeTaskEntityStatus.none,
        id: '1234',
      ),
    ],
    challengeStatus: ChallengeStatus.notStarted,
  );
}
