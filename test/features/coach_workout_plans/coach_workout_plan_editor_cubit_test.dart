import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:muta_app/coach_app/workout_plans/data/coach_plan_models.dart';
import 'package:muta_app/coach_app/workout_plans/data/coach_plans_repository.dart';
import 'package:muta_app/coach_app/workout_plans/presentation/cubit/coach_workout_plan_editor_cubit.dart';
import 'package:muta_app/coach_app/workout_plans/presentation/cubit/coach_workout_plans_state.dart';

class _MockRepository extends Mock implements CoachPlansRepository {}

void main() {
  late _MockRepository repository;

  setUp(() => repository = _MockRepository());

  blocTest<CoachWorkoutPlanEditorCubit, CoachWorkoutPlanEditorState>(
    'updates the exercise without mutating the previous draft or losing its identity',
    build: () => CoachWorkoutPlanEditorCubit(
      repository,
      uploadImage: (_) async => ('url', 'image-id'),
    ),
    act: (cubit) {
      final original = cubit.state.draft;
      final originalExercise = original.days.single.exercises.single;
      cubit.updateExercise(
        0,
        0,
        (exercise) => exercise.copyWith(title: 'Squat'),
      );
      cubit.changeExerciseType(0, 0, 'time');
      expect(
        cubit.state.draft.days.single.exercises.single.localId,
        same(originalExercise.localId),
      );
      cubit.addExercise(0);
      cubit.removeExercise(0, 0);

      expect(original.days.single.exercises.single.title, isEmpty);
      expect(originalExercise.durationSeconds, isNull);
    },
    expect: () => [
      isA<CoachWorkoutPlanEditorState>().having(
        (state) => state.draft.days.single.exercises.single.title,
        'exercise title',
        'Squat',
      ),
      isA<CoachWorkoutPlanEditorState>().having(
        (state) => state.draft.days.single.exercises.single.durationSeconds,
        'timed exercise default',
        30,
      ),
      isA<CoachWorkoutPlanEditorState>().having(
        (state) => state.draft.days.single.exercises.length,
        'exercise count after adding',
        2,
      ),
      isA<CoachWorkoutPlanEditorState>().having(
        (state) => state.draft.days.single.exercises.single.title,
        'remaining exercise title',
        isEmpty,
      ),
    ],
  );

  test('keeps edits made while the cover is uploading', () async {
    final upload = Completer<(String, String)>();
    final cubit = CoachWorkoutPlanEditorCubit(
      repository,
      uploadImage: (_) => upload.future,
    );
    addTearDown(cubit.close);

    final task = cubit.uploadCover('cover.png');
    expect(cubit.state.isUploading, isTrue);
    cubit.updateDraft((draft) => draft.copyWith(title: 'Evening routine'));

    upload.complete(('cover-url', 'cover-id'));
    await task;

    expect(cubit.state.isUploading, isFalse);
    expect(cubit.state.draft.title, 'Evening routine');
    expect(cubit.state.draft.imageUrl, 'cover-url');
    expect(cubit.state.draft.imagePublicId, 'cover-id');
  });

  test('blocks duplicate saves and submits the selected clients', () async {
    const initial = CoachPlanDraft(
      id: 'plan-id',
      title: 'Plan',
      description: 'Description',
      categoryId: 'category-id',
      imageUrl: 'cover-url',
      imagePublicId: 'cover-id',
      days: [
        CoachDayDraft(
          exercises: [CoachExerciseDraft(title: 'Squat', instruction: 'Stand')],
        ),
      ],
    );
    final save = Completer<void>();
    final cubit = CoachWorkoutPlanEditorCubit(
      repository,
      initial: initial,
      uploadImage: (_) async => ('url', 'id'),
    );
    addTearDown(cubit.close);
    final draft = cubit.state.draft;
    when(
      () => repository.save(draft, assignTo: ['client-id']),
    ).thenAnswer((_) => save.future);

    cubit.selectClients(['client-id']);
    final task = cubit.save();
    await cubit.save();
    expect(cubit.state.isSaving, isTrue);
    save.complete();
    await task;

    verify(() => repository.save(draft, assignTo: ['client-id'])).called(1);
    expect(cubit.state.didSave, isTrue);
    expect(cubit.state.notice?.message, 'Plan updated');
  });
}
