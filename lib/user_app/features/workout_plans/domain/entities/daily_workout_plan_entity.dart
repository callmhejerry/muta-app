import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/entities/workout_exercise_entity.dart';

part 'daily_workout_plan_entity.freezed.dart';

@freezed
abstract class DailyWorkoutPlanEntity with _$DailyWorkoutPlanEntity {
  const DailyWorkoutPlanEntity._();

  const factory DailyWorkoutPlanEntity({
    required String id,
    required int dayNumber,
    required String? dayLabel,
    required String? dateLabel,
    required DateTime date,
    required List<WorkoutExerciseEntity> exercises,
  }) = _DailyWorkoutPlanEntity;

  bool get isCompleted {
    for (var exercise in exercises) {
      if (!exercise.isCompleted) {
        return false;
      }
    }
    return true;
  }

  int getNumberOfExercisesCompleted() {
    int completed = 0;
    for (var exercise in exercises) {
      if (exercise.isCompleted) {
        completed += 1;
      }
    }
    return completed;
  }

  static DailyWorkoutPlanEntity sample = DailyWorkoutPlanEntity(
    dayNumber: 0,
    dateLabel: "Day 1",
    dayLabel: "Day 2",
    id: '1232434343',
    exercises: List.generate(10, (index) {
      return WorkoutExerciseEntity(
        isCompleted: false,
        image: null,
        animation: 'plank.gif',
        id: '643f1c4e2b1c4e2b1c4e2b1c',
        restBetweenSet: 30,
        set: 3,
        ytLink: '',
        status: 'in-progress',
        breathingTips: [
          'Inhale as you lower into the squat.',
          'Exhale as you push through your heels to stand back up.',
        ],
        durationInSecs: 20,
        focusArea: WorkoutExerciseFocusArea.sampleList,
        instruction:
            'Lower your body by bending your knees and pushing your hips back — like you’re sitting in a chair.',
        mistakesToAvoid: [
          'Knees collapsing inward — keep them tracking over your toes.',
        ],
        name: 'bodyweight squats',
        reps: 0,
        type: WorkoutExerciseType.timeBased,
      );
    }),
    date: DateTime.now(),
  );
}
