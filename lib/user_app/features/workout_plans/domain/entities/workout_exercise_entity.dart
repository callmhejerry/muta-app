import 'package:freezed_annotation/freezed_annotation.dart';

part 'workout_exercise_entity.freezed.dart';

@freezed
abstract class WorkoutExerciseEntity with _$WorkoutExerciseEntity {
  const factory WorkoutExerciseEntity({
    required String id,
    required String name,
    required WorkoutExerciseType type,
    String? animation,
    String? ytLink,
    int? durationInSecs,
    int? reps,
    required String instruction,
    required List<WorkoutExerciseFocusArea> focusArea,
    required List<String> mistakesToAvoid,
    required List<String> breathingTips,
    required String status,
    int? restBetweenSet,
    int? set,
    String? image,
    required bool isCompleted,
  }) = _WorkoutExerciseEntity;
}

enum WorkoutExerciseType { timeBased, repsBased }

class WorkoutExerciseFocusArea {
  final String title;
  final bool isSelected;

  WorkoutExerciseFocusArea({required this.isSelected, required this.title});

  static WorkoutExerciseFocusArea sample = WorkoutExerciseFocusArea(
    isSelected: true,
    title: "Chest",
  );

  static List<WorkoutExerciseFocusArea> sampleList = _focusArea
      .map(
        (fa) => WorkoutExerciseFocusArea(
          isSelected: fa['value'],
          title: fa['name'],
        ),
      )
      .toList();

  static final List<Map<String, dynamic>> _focusArea = [
    {'name': 'Thighs', 'value': true},
    {'name': 'Chest', 'value': true},
    {'name': 'Hamstrings', 'value': true},
    {'name': 'Quadriceps', 'value': false},
    {'name': 'Glutes', 'value': false},
    {'name': 'Chest', 'value': false},
  ];
}

