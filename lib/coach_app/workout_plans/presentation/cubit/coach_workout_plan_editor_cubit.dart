import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/coach_plan_models.dart';
import '../../data/coach_plans_repository.dart';
import 'coach_workout_plans_state.dart';

class CoachWorkoutPlanEditorCubit extends Cubit<CoachWorkoutPlanEditorState> {
  CoachWorkoutPlanEditorCubit(
    this._repository, {
    CoachPlanDraft initial = const CoachPlanDraft(),
    required this._uploadImage,
  }) : super(
         CoachWorkoutPlanEditorState(
           draft: initial.copyWith(
             days: initial.days.map(_identifyDay).toList(),
           ),
         ),
       );

  final CoachPlansRepository _repository;
  final Future<(String, String)> Function(String path) _uploadImage;

  static CoachDayDraft _identifyDay(CoachDayDraft day) => day.copyWith(
    localId: Object(),
    exercises: [
      for (final exercise in day.exercises)
        exercise.copyWith(localId: Object()),
    ],
  );

  Future<void> loadCategories() async {
    try {
      final categories = await _repository.categories();
      if (!isClosed) emit(state.copyWith(categories: categories));
    } catch (error, stackTrace) {
      if (isClosed) return;
      emit(
        state.copyWith(
          notice: WorkoutPlanNotice.failure(
            'Could not load categories',
            error,
            stackTrace,
          ),
        ),
      );
    }
  }

  void updateDraft(CoachPlanDraft Function(CoachPlanDraft) update) {
    emit(state.copyWith(draft: update(state.draft)));
  }

  void selectClients(List<String> clients) {
    emit(state.copyWith(assignTo: List.of(clients)));
  }

  void addDay() {
    updateDraft(
      (draft) => draft.copyWith(
        days: [...draft.days, _identifyDay(const CoachDayDraft())],
      ),
    );
  }

  void removeDay(int index) {
    if (state.draft.days.length <= 1) return;
    updateDraft(
      (draft) => draft.copyWith(days: [...draft.days]..removeAt(index)),
    );
  }

  void _updateDay(int index, CoachDayDraft Function(CoachDayDraft) update) {
    updateDraft((draft) {
      final days = [...draft.days];
      days[index] = update(days[index]);
      return draft.copyWith(days: days);
    });
  }

  void addExercise(int dayIndex) {
    _updateDay(
      dayIndex,
      (day) => day.copyWith(
        exercises: [
          ...day.exercises,
          CoachExerciseDraft(localId: Object()),
        ],
      ),
    );
  }

  void removeExercise(int dayIndex, int exerciseIndex) {
    if (state.draft.days[dayIndex].exercises.length <= 1) return;
    _updateDay(
      dayIndex,
      (day) =>
          day.copyWith(exercises: [...day.exercises]..removeAt(exerciseIndex)),
    );
  }

  void updateExercise(
    int dayIndex,
    int exerciseIndex,
    CoachExerciseDraft Function(CoachExerciseDraft) update,
  ) {
    _updateDay(dayIndex, (day) {
      final exercises = [...day.exercises];
      exercises[exerciseIndex] = update(exercises[exerciseIndex]);
      return day.copyWith(exercises: exercises);
    });
  }

  void changeExerciseType(int dayIndex, int exerciseIndex, String type) {
    updateExercise(dayIndex, exerciseIndex, (exercise) {
      return type == 'time'
          ? exercise.copyWith(
              type: type,
              durationSeconds: exercise.durationSeconds ?? 30,
            )
          : exercise.copyWith(
              type: type,
              sets: exercise.sets ?? 3,
              reps: exercise.reps ?? 10,
            );
    });
  }

  Future<void> uploadCover(String path) async {
    if (state.isSaving || state.isUploading) return;
    emit(state.copyWith(isUploading: true, notice: null));
    try {
      final (url, publicId) = await _uploadImage(path);
      if (isClosed) return;
      emit(
        state.copyWith(
          isUploading: false,
          draft: state.draft.copyWith(imageUrl: url, imagePublicId: publicId),
        ),
      );
    } catch (error, stackTrace) {
      if (isClosed) return;
      emit(
        state.copyWith(
          isUploading: false,
          notice: WorkoutPlanNotice.failure(
            'Image upload failed',
            error,
            stackTrace,
          ),
        ),
      );
    }
  }

  Future<void> save() async {
    if (state.isSaving || state.isUploading || state.didSave) return;
    final draft = state.draft;
    final validationError = draft.validate();
    if (validationError != null) {
      emit(
        state.copyWith(
          notice: WorkoutPlanNotice(
            WorkoutPlanNoticeKind.info,
            validationError,
            title: 'Almost there',
          ),
        ),
      );
      return;
    }

    final assignTo = state.assignTo;
    emit(state.copyWith(isSaving: true, notice: null));
    try {
      await _repository.save(
        draft,
        assignTo: assignTo.isEmpty ? null : assignTo,
      );
      if (isClosed) return;
      emit(
        state.copyWith(
          isSaving: false,
          didSave: true,
          notice: WorkoutPlanNotice(
            WorkoutPlanNoticeKind.success,
            draft.id == null ? 'Plan created' : 'Plan updated',
          ),
        ),
      );
    } catch (error, stackTrace) {
      if (isClosed) return;
      emit(
        state.copyWith(
          isSaving: false,
          notice: WorkoutPlanNotice.failure(
            'Could not save plan',
            error,
            stackTrace,
          ),
        ),
      );
    }
  }
}
