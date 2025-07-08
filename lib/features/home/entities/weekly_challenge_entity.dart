import 'package:muta_app/features/home/blocs/daily_challenge_bloc/daily_challenge_state.dart';
import 'package:muta_app/features/home/entities/daily_challenge.dart';

class WeeklyChallengeEntity {
  final String title;
  final int streak;
  final String id;
  final String difficulty;
  final int week;
  final DateTime startDay;
  final DateTime endDay;
  final String goal;
  final int durationInMinutes;
  final List<ChallengeTaskEntity> tasks;
  final ChallengeStatus challengeStatus;

  WeeklyChallengeEntity({
    required this.endDay,
    required this.goal,
    required this.startDay,
    required this.streak,
    required this.title,
    required this.week,
    required this.difficulty,
    required this.id,
    required this.durationInMinutes,
    required this.tasks,
    required this.challengeStatus,
  });

  /// Converts a [WeeklyChallengeEntity] instance into a JSON-compatible [Map].
  ///
  /// DateTime objects are converted to ISO 8601 strings for easy serialization.
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'id': id,
      'streak': streak,
      'week': week,
      'startDay': startDay.toIso8601String(),
      'endDay': endDay.toIso8601String(),
      'goal': goal,
      'durationInMinutes': durationInMinutes,
      'tasks': tasks,
      'difficulty': difficulty,
      'challengeStatus': challengeStatus.toJson(),
    };
  }

  /// Creates a [WeeklyChallengeEntity] instance from a JSON [Map].
  ///
  /// DateTime strings (expected to be in ISO 8601 format) are parsed back
  /// into DateTime objects.
  factory WeeklyChallengeEntity.fromJson(Map<String, dynamic> json) {
    return WeeklyChallengeEntity(
      id: json['id'] ?? "",
      title: json['title'] as String,
      streak: json['streak'] as int,
      week: json['week'] as int,
      difficulty: json['difficulty'],
      startDay: DateTime.parse(json['startDay'] as String),
      endDay: DateTime.parse(json['endDay'] as String),
      goal: json['goal'] as String,
      durationInMinutes: json['durationInMinutes'],
      tasks: ChallengeTaskEntity.toList(json['tasks']),
      challengeStatus: ChallengeStatus.fromJson(json['challengeStatus']),
    );
  }

  WeeklyChallengeEntity copyWith({
    int? streak,
    List<ChallengeTaskEntity>? tasks,
  }) {
    return WeeklyChallengeEntity(
      endDay: endDay,
      goal: goal,
      startDay: startDay,
      streak: streak ?? this.streak,
      title: title,
      week: week,
      difficulty: difficulty,
      id: id,
      durationInMinutes: durationInMinutes,
      tasks: tasks ?? this.tasks,
      challengeStatus: challengeStatus,
    );
  }

  // Optional: Override toString for better debugging
  @override
  String toString() {
    return 'WeeklyChallengeEntity(title: $title, streak: $streak, week: $week, startDay: $startDay, endDay: $endDay, goal: $goal, challengeStatus: $challengeStatus, id: $id)';
  }

  static WeeklyChallengeEntity sample = WeeklyChallengeEntity(
    id: '12345666',
    endDay: DateTime.now().add(Duration(days: 7)),
    goal:
        "Complete The Workout Hebdomadaire 1 challenge + send a message on forum",
    startDay: DateTime.now(),
    streak: 5,
    title: "Core Workout",
    difficulty: 'Hard',
    week: 43,
    durationInMinutes: 30,
    tasks: [
      ChallengeTaskEntity(
        id: '1234',
        buttonTitle: "Mark as done",
        title: 'Drink water for 10 mins',
        status: ChallengeTaskEntityStatus.none,
      ),
      ChallengeTaskEntity(
        id: '11234',
        buttonTitle: "Mark as done",
        title: 'Take 5 mins nap',
        status: ChallengeTaskEntityStatus.none,
      ),
    ],
    challengeStatus: ChallengeStatus.notStarted,
  );
}
