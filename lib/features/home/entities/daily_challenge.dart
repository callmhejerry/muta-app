import 'package:muta_app/features/home/blocs/daily_challenge_bloc/daily_challenge_state.dart';

class ChallengeTaskEntity {
  final String title;
  final String buttonTitle;
  ChallengeTaskEntity({required this.buttonTitle, required this.title});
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

  DailyChallengeEntity({
    required this.date,
    required this.difficulty,
    required this.durationInMinutes,
    required this.goal,
    required this.streak,
    required this.title,
    required this.tasks,
    required this.challengeStatus,
  });

  factory DailyChallengeEntity.fromJson(Map<String, dynamic> json) {
    return DailyChallengeEntity(
      date: DateTime.parse(json['date']).toLocal(),
      difficulty: json['difficulty'],
      durationInMinutes: json['durationInMinutes'],
      goal: json['goal'],
      streak: json['streak'],
      title: json['title'],
      tasks: json['tasks'],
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
      'tasks': tasks,
      'challengeStatus': challengeStatus.toJson(),
    };
  }

  static DailyChallengeEntity sample = DailyChallengeEntity(
    date: DateTime.now(),
    difficulty: "Hard",
    durationInMinutes: 1,
    goal: "Complete 25-Min Core Burner workout + log your weight",
    streak: 7,
    title: "Bulgarian Lunges",
    tasks: [
      ChallengeTaskEntity(
        buttonTitle: "Mark as done",
        title: 'Drink water for 10 mins',
      ),
      ChallengeTaskEntity(
        buttonTitle: "Mark as done",
        title: 'Take 5 mins nap',
      ),
    ],
    challengeStatus: ChallengeStatus.notStarted,
  );
}
