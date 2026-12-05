import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/locator.dart';
import 'package:muta_app/shared_features/shared/service/file_upload_datasource.dart';
import 'package:muta_app/shared_features/shared/service/image_service.dart';

import '../data/coach_plan_models.dart';
import '../data/coach_plans_repository.dart';

import 'cubit/coach_client_picker_cubit.dart';
import 'cubit/coach_workout_plan_editor_cubit.dart';
import 'cubit/coach_workout_plans_cubit.dart';
import 'cubit/coach_workout_plans_state.dart';

void _showNotice(WorkoutPlanNotice notice) {
  switch (notice.kind) {
    case WorkoutPlanNoticeKind.info:
      showInfoMessage(notice.message, title: notice.title);
    case WorkoutPlanNoticeKind.success:
      showSuccessMessage(notice.message);
    case WorkoutPlanNoticeKind.error:
      showErrorMessage(
        notice.message,
        title: notice.title,
        error: notice.error,
        stackTrace: notice.stackTrace,
      );
  }
}

/// Opens the coach's workout plans (#2). Plain Navigator push: no route
/// code generation required.
Future<void> openCoachWorkoutPlans(BuildContext context) {
  return Navigator.of(
    context,
  ).push(MaterialPageRoute(builder: (_) => const CoachWorkoutPlansScreen()));
}

/// #2 — coaches create and edit personalised workout plans for their
/// clients (previously only possible on the Admin page). Plans created here
/// are private: only the coach and the clients they share them with see them.
class CoachWorkoutPlansScreen extends StatelessWidget {
  const CoachWorkoutPlansScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          CoachWorkoutPlansCubit(CoachPlansRepository(appClient: sl()))..load(),
      child: const _CoachWorkoutPlansView(),
    );
  }
}

class _CoachWorkoutPlansView extends StatelessWidget {
  const _CoachWorkoutPlansView();

  Future<void> _openEditor(
    BuildContext context, [
    CoachPlanSummary? plan,
  ]) async {
    final cubit = context.read<CoachWorkoutPlansCubit>();
    final saved = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => CoachWorkoutPlanEditorScreen(
          initial: plan == null ? null : cubit.draftFor(plan),
        ),
      ),
    );
    if (context.mounted && saved == true) await cubit.load();
  }

  Future<void> _share(BuildContext context, CoachPlanSummary plan) async {
    final cubit = context.read<CoachWorkoutPlansCubit>();
    final selected = await showClientPicker(
      context,
      initiallySelected: cubit.draftFor(plan).assignedTo,
    );
    if (context.mounted && selected != null) {
      await cubit.share(plan.id, selected);
    }
  }

  Future<void> _delete(BuildContext context, CoachPlanSummary plan) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Delete plan?'),
        content: Text('"${plan.title}" will be removed for all clients.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(c).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(c).pop(true),
            style: TextButton.styleFrom(foregroundColor: AppColors.error),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (context.mounted && ok == true) {
      await context.read<CoachWorkoutPlansCubit>().delete(plan.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My workout plans')),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.primaryColor,
        foregroundColor: Colors.white,
        onPressed: () => _openEditor(context),
        icon: const Icon(Icons.add),
        label: const Text('New plan'),
      ),
      body: SafeArea(
        child: BlocConsumer<CoachWorkoutPlansCubit, CoachWorkoutPlansState>(
          listenWhen: (previous, current) => previous.notice != current.notice,
          listener: (context, state) {
            if (state.notice case final notice?) _showNotice(notice);
          },
          builder: (context, state) {
            final cubit = context.read<CoachWorkoutPlansCubit>();
            if (state.status == StateStatus.loading) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.primaryColor),
              );
            }
            if (state.status == StateStatus.error) {
              return Center(
                child: TextButton(
                  onPressed: cubit.load,
                  child: Text(
                    '${state.errorMessage}\nTap to retry',
                    textAlign: TextAlign.center,
                  ),
                ),
              );
            }
            final plans = state.plans;
            if (plans.isEmpty) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Text(
                    'Create personalised workout plans and share them with your clients.',
                    textAlign: TextAlign.center,
                    style: AppText.bodyBase,
                  ),
                ),
              );
            }
            return RefreshIndicator(
              onRefresh: cubit.load,
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 96),
                itemCount: plans.length,
                separatorBuilder: (_, _) => const Gap(12),
                itemBuilder: (context, i) {
                  final plan = plans[i];
                  return Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xffE5E7EB)),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: SizedBox.square(
                          dimension: 52,
                          child: plan.imageUrl != null
                              ? CachedNetworkImage(
                                  imageUrl: plan.imageUrl!,
                                  fit: BoxFit.cover,
                                )
                              : Container(
                                  color: AppColors.primaryColor10,
                                  child: const Icon(Icons.fitness_center),
                                ),
                        ),
                      ),
                      title: Text(plan.title, style: AppText.bodyBase),
                      subtitle: Text(
                        '${plan.days} day(s) · ${plan.level} · shared with ${plan.assignedCount}',
                        style: AppText.tinyText,
                      ),
                      onTap: () => _openEditor(context, plan),
                      trailing: PopupMenuButton<String>(
                        enabled: !state.isMutating,
                        onSelected: (value) {
                          if (value == 'edit') _openEditor(context, plan);
                          if (value == 'share') _share(context, plan);
                          if (value == 'delete') _delete(context, plan);
                        },
                        itemBuilder: (_) => const [
                          PopupMenuItem(value: 'edit', child: Text('Edit')),
                          PopupMenuItem(
                            value: 'share',
                            child: Text('Share with clients'),
                          ),
                          PopupMenuItem(value: 'delete', child: Text('Delete')),
                        ],
                      ),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Multi-select of the coach's current clients. Returns selected ids.
Future<List<String>?> showClientPicker(
  BuildContext context, {
  List<String> initiallySelected = const [],
}) {
  return showModalBottomSheet<List<String>>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => BlocProvider(
      create: (_) => CoachClientPickerCubit(
        CoachPlansRepository(appClient: sl()),
        initiallySelected,
      )..load(),
      child: const _ClientPicker(),
    ),
  );
}

class _ClientPicker extends StatelessWidget {
  const _ClientPicker();

  @override
  Widget build(BuildContext context) {
    final state = context.watch<CoachClientPickerCubit>().state;
    final cubit = context.read<CoachClientPickerCubit>();
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * .75,
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Share with clients', style: AppText.bodyLarge),
            const Gap(12),
            Flexible(
              child: switch (state) {
                CoachClientPickerState(isLoading: true) => const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: CircularProgressIndicator(),
                  ),
                ),
                CoachClientPickerState(:final errorMessage?) => TextButton(
                  onPressed: cubit.load,
                  child: Text(
                    '$errorMessage\nTap to retry',
                    textAlign: TextAlign.center,
                  ),
                ),
                CoachClientPickerState(clients: []) => const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Text('You have no subscribed clients yet.'),
                ),
                _ => ListView(
                  shrinkWrap: true,
                  children: [
                    for (final client in state.clients)
                      CheckboxListTile(
                        value: state.selected.contains(client.id),
                        activeColor: AppColors.primaryColor,
                        contentPadding: EdgeInsets.zero,
                        title: Text(client.name),
                        onChanged: (value) =>
                            cubit.select(client.id, value == true),
                      ),
                  ],
                ),
              },
            ),
            const Gap(12),
            AppPrimaryButton(
              onTap: () => Navigator.of(context).pop(state.selected.toList()),
              child: Text('Done', style: AppText.buttonText),
            ),
          ],
        ),
      ),
    );
  }
}

/// Create / edit a workout plan.
class CoachWorkoutPlanEditorScreen extends StatelessWidget {
  final CoachPlanDraft? initial;
  const CoachWorkoutPlanEditorScreen({super.key, this.initial});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CoachWorkoutPlanEditorCubit(
        CoachPlansRepository(appClient: sl()),
        initial: initial ?? const CoachPlanDraft(),
        uploadImage: (path) =>
            sl<FileUploadDatasource>().uploadSingleImage(imageUrl: path),
      )..loadCategories(),
      child:
          BlocListener<
            CoachWorkoutPlanEditorCubit,
            CoachWorkoutPlanEditorState
          >(
            listenWhen: (previous, current) =>
                previous.notice != current.notice,
            listener: (context, state) {
              if (state.notice case final notice?) _showNotice(notice);
              if (state.didSave) Navigator.of(context).pop(true);
            },
            child: const _CoachWorkoutPlanEditorView(),
          ),
    );
  }
}

class _CoachWorkoutPlanEditorView extends StatelessWidget {
  const _CoachWorkoutPlanEditorView();

  Future<void> _pickImage(BuildContext context) async {
    final file = await sl<ImageService>().pickAndProcessImageWithDialog(
      context,
    );
    if (context.mounted && file != null) {
      await context.read<CoachWorkoutPlanEditorCubit>().uploadCover(file.path);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CoachWorkoutPlanEditorCubit>();
    final state = context.watch<CoachWorkoutPlanEditorCubit>().state;
    final draft = state.draft;
    final isEdit = draft.id != null;
    final category = state.categories.any((item) => item.$1 == draft.categoryId)
        ? draft.categoryId
        : null;

    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? 'Edit plan' : 'New workout plan')),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(20, 8, 20, 16),
        child: AppPrimaryButton(
          showLoading: state.isSaving,
          isDisabled: state.isUploading,
          onTap: cubit.save,
          child: Text(
            isEdit ? 'Save changes' : 'Create plan',
            style: AppText.buttonText,
          ),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          children: [
            _CoverPicker(
              imageUrl: draft.imageUrl,
              uploading: state.isUploading,
              onTap: () => _pickImage(context),
            ),
            const Gap(16),
            _field(
              label: 'Title',
              initial: draft.title,
              onChanged: (v) =>
                  cubit.updateDraft((draft) => draft.copyWith(title: v)),
            ),
            _field(
              label: 'Description',
              initial: draft.description,
              maxLines: 3,
              onChanged: (v) =>
                  cubit.updateDraft((draft) => draft.copyWith(description: v)),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: DropdownButtonFormField<String>(
                key: ValueKey(category),
                initialValue: category,
                isExpanded: true,
                decoration: _decoration('Category'),
                items: [
                  for (final (id, title) in state.categories)
                    DropdownMenuItem(value: id, child: Text(title)),
                ],
                onChanged: (value) => cubit.updateDraft(
                  (draft) => draft.copyWith(categoryId: value),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: DropdownButtonFormField<String>(
                initialValue: draft.level,
                decoration: _decoration('Level'),
                items: const ['beginner', 'intermediate', 'advanced']
                    .map(
                      (l) => DropdownMenuItem(
                        value: l,
                        child: Text(l[0].toUpperCase() + l.substring(1)),
                      ),
                    )
                    .toList(),
                onChanged: (v) => cubit.updateDraft(
                  (draft) => draft.copyWith(level: v ?? 'beginner'),
                ),
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: _numberField(
                    label: 'Minutes per session',
                    initial: draft.durationMinutes,
                    onChanged: (v) => cubit.updateDraft(
                      (draft) => draft.copyWith(durationMinutes: v),
                    ),
                  ),
                ),
                const Gap(12),
                Expanded(
                  child: _numberField(
                    label: 'Calories (approx.)',
                    initial: draft.calories,
                    onChanged: (v) => cubit.updateDraft(
                      (draft) => draft.copyWith(calories: v),
                    ),
                  ),
                ),
              ],
            ),
            const Gap(8),
            Text('Days', style: AppText.bodyLarge),
            const Gap(8),
            ...draft.days.asMap().entries.map(
              (entry) => _DayCard(
                key: ObjectKey(entry.value.localId),
                index: entry.key,
                day: entry.value,
                onRemove: draft.days.length > 1
                    ? () => cubit.removeDay(entry.key)
                    : null,
              ),
            ),
            TextButton.icon(
              onPressed: cubit.addDay,
              icon: const Icon(Icons.add),
              label: const Text('Add day'),
            ),
            const Gap(8),
            OutlinedButton.icon(
              onPressed: () async {
                final picked = await showClientPicker(
                  context,
                  initiallySelected: state.assignTo.isEmpty
                      ? draft.assignedTo
                      : state.assignTo,
                );
                if (context.mounted && picked != null) {
                  cubit.selectClients(picked);
                }
              },
              icon: const Icon(Icons.group_add_outlined),
              label: Text(
                state.assignTo.isEmpty
                    ? 'Share with clients (optional)'
                    : 'Will be shared with ${state.assignTo.length} client(s)',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

InputDecoration _decoration(String label) => InputDecoration(
  labelText: label,
  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
  isDense: true,
);

Widget _field({
  required String label,
  required String initial,
  required ValueChanged<String> onChanged,
  int maxLines = 1,
}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: TextFormField(
      // keyed by label so switching exercise type never reuses a field
      key: ValueKey('text-$label'),
      initialValue: initial,
      maxLines: maxLines,
      decoration: _decoration(label),
      onChanged: onChanged,
    ),
  );
}

Widget _numberField({
  required String label,
  required int? initial,
  required ValueChanged<int> onChanged,
}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: TextFormField(
      key: ValueKey('number-$label'),
      initialValue: initial?.toString() ?? '',
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      decoration: _decoration(label),
      onChanged: (v) => onChanged(int.tryParse(v) ?? 0),
    ),
  );
}

class _CoverPicker extends StatelessWidget {
  final String? imageUrl;
  final bool uploading;
  final VoidCallback onTap;
  const _CoverPicker({
    required this.imageUrl,
    required this.uploading,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: uploading ? null : onTap,
      borderRadius: BorderRadius.circular(12),
      child: AspectRatio(
        aspectRatio: 16 / 7,
        child: Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: AppColors.primaryColor10,
            borderRadius: BorderRadius.circular(12),
          ),
          child: uploading
              ? const Center(child: CircularProgressIndicator())
              : imageUrl != null
              ? CachedNetworkImage(imageUrl: imageUrl!, fit: BoxFit.cover)
              : const Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.add_photo_alternate_outlined, size: 32),
                      Text('Add cover image'),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}

class _DayCard extends StatelessWidget {
  final int index;
  final CoachDayDraft day;
  final VoidCallback? onRemove;

  const _DayCard({
    super.key,
    required this.index,
    required this.day,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CoachWorkoutPlanEditorCubit>();
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: Color(0xffE5E7EB)),
      ),
      child: ExpansionTile(
        initiallyExpanded: index == 0,
        title: Text('Day ${index + 1}'),
        subtitle: Text('${day.exercises.length} exercise(s)'),
        trailing: onRemove == null
            ? null
            : IconButton(
                icon: const Icon(Icons.delete_outline),
                onPressed: onRemove,
              ),
        childrenPadding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
        children: [
          ...day.exercises.asMap().entries.map(
            (e) => _ExerciseEditor(
              key: ObjectKey(e.value.localId),
              exercise: e.value,
              onChanged: (update) => cubit.updateExercise(index, e.key, update),
              onTypeChanged: (type) =>
                  cubit.changeExerciseType(index, e.key, type),
              onRemove: day.exercises.length > 1
                  ? () => cubit.removeExercise(index, e.key)
                  : null,
            ),
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: () => cubit.addExercise(index),
              icon: const Icon(Icons.add),
              label: const Text('Add exercise'),
            ),
          ),
        ],
      ),
    );
  }
}

class _ExerciseEditor extends StatelessWidget {
  final CoachExerciseDraft exercise;
  final ValueChanged<CoachExerciseDraft Function(CoachExerciseDraft)> onChanged;
  final ValueChanged<String> onTypeChanged;
  final VoidCallback? onRemove;

  const _ExerciseEditor({
    super.key,
    required this.exercise,
    required this.onChanged,
    required this.onTypeChanged,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xffF9FAFB),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _field(
                  label: 'Exercise',
                  initial: exercise.title,
                  onChanged: (v) =>
                      onChanged((exercise) => exercise.copyWith(title: v)),
                ),
              ),
              if (onRemove != null)
                IconButton(icon: const Icon(Icons.close), onPressed: onRemove),
            ],
          ),
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'set-reps', label: Text('Sets × reps')),
              ButtonSegment(value: 'time', label: Text('Timed')),
            ],
            selected: {exercise.type},
            onSelectionChanged: (selection) => onTypeChanged(selection.first),
          ),
          const Gap(12),
          if (exercise.type == 'set-reps')
            Row(
              children: [
                Expanded(
                  child: _numberField(
                    label: 'Sets',
                    initial: exercise.sets,
                    onChanged: (v) =>
                        onChanged((exercise) => exercise.copyWith(sets: v)),
                  ),
                ),
                const Gap(8),
                Expanded(
                  child: _numberField(
                    label: 'Reps',
                    initial: exercise.reps,
                    onChanged: (v) =>
                        onChanged((exercise) => exercise.copyWith(reps: v)),
                  ),
                ),
                const Gap(8),
                Expanded(
                  child: _numberField(
                    label: 'Rest (s)',
                    initial: exercise.restSeconds,
                    onChanged: (v) => onChanged(
                      (exercise) => exercise.copyWith(restSeconds: v),
                    ),
                  ),
                ),
              ],
            )
          else
            Row(
              children: [
                Expanded(
                  child: _numberField(
                    label: 'Duration (s)',
                    initial: exercise.durationSeconds,
                    onChanged: (v) => onChanged(
                      (exercise) => exercise.copyWith(durationSeconds: v),
                    ),
                  ),
                ),
                const Gap(8),
                Expanded(
                  child: _numberField(
                    label: 'Rest (s)',
                    initial: exercise.restSeconds,
                    onChanged: (v) => onChanged(
                      (exercise) => exercise.copyWith(restSeconds: v),
                    ),
                  ),
                ),
              ],
            ),
          _field(
            label: 'Instructions',
            initial: exercise.instruction,
            maxLines: 3,
            onChanged: (v) =>
                onChanged((exercise) => exercise.copyWith(instruction: v)),
          ),
          _field(
            label: 'YouTube link (optional)',
            initial: exercise.youtubeLink ?? '',
            onChanged: (v) =>
                onChanged((exercise) => exercise.copyWith(youtubeLink: v)),
          ),
        ],
      ),
    );
  }
}
