import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:muta_app/core/enums/state_status.dart';

import '../../data/coach_plan_models.dart';

part 'coach_workout_plans_state.freezed.dart';

enum WorkoutPlanNoticeKind { info, success, error }

class WorkoutPlanNotice {
  const WorkoutPlanNotice(
    this.kind,
    this.message, {
    this.title,
    this.error,
    this.stackTrace,
  });

  WorkoutPlanNotice.failure(String title, Object error, StackTrace stackTrace)
    : this(
        WorkoutPlanNoticeKind.error,
        error.toString(),
        title: title,
        error: error,
        stackTrace: stackTrace,
      );

  final WorkoutPlanNoticeKind kind;
  final String message;
  final String? title;
  final Object? error;
  final StackTrace? stackTrace;
}

@freezed
abstract class CoachWorkoutPlansState with _$CoachWorkoutPlansState {
  const factory CoachWorkoutPlansState({
    @Default(StateStatus.loading) StateStatus status,
    @Default([]) List<CoachPlanSummary> plans,
    String? errorMessage,
    @Default(false) bool isMutating,
    WorkoutPlanNotice? notice,
  }) = _CoachWorkoutPlansState;
}

@freezed
abstract class CoachClientPickerState with _$CoachClientPickerState {
  const factory CoachClientPickerState({
    @Default(true) bool isLoading,
    @Default([]) List<CoachClient> clients,
    @Default({}) Set<String> selected,
    String? errorMessage,
  }) = _CoachClientPickerState;
}

@freezed
abstract class CoachWorkoutPlanEditorState with _$CoachWorkoutPlanEditorState {
  const factory CoachWorkoutPlanEditorState({
    required CoachPlanDraft draft,
    @Default([]) List<(String, String)> categories,
    @Default([]) List<String> assignTo,
    @Default(false) bool isSaving,
    @Default(false) bool isUploading,
    @Default(false) bool didSave,
    WorkoutPlanNotice? notice,
  }) = _CoachWorkoutPlanEditorState;
}
