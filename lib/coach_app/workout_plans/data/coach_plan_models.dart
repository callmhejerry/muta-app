import 'package:freezed_annotation/freezed_annotation.dart';

part 'coach_plan_models.freezed.dart';

/// Editable workout plan used by the coach plan builder (#2).
/// Mirrors the API's WorkoutPlan shape (planRounds = days, rounds = exercises).
@freezed
abstract class CoachExerciseDraft with _$CoachExerciseDraft {
  const CoachExerciseDraft._();

  const factory CoachExerciseDraft({
    Object? localId,
    @Default('') String title,
    @Default('set-reps') String type,
    int? durationSeconds,
    @Default(3) int? sets,
    @Default(10) int? reps,
    @Default(30) int restSeconds,
    @Default('') String instruction,
    String? youtubeLink,
  }) = _CoachExerciseDraft;

  factory CoachExerciseDraft.fromJson(Map<String, dynamic> json) {
    return CoachExerciseDraft(
      title: json['title']?.toString() ?? '',
      type: json['workoutExerciseType']?.toString() ?? 'set-reps',
      durationSeconds: (json['duration'] as num?)?.toInt(),
      sets: (json['set'] as num?)?.toInt(),
      reps: (json['reps'] as num?)?.toInt(),
      restSeconds: (json['restBetweenSet'] as num?)?.toInt() ?? 30,
      instruction: json['instruction']?.toString() ?? '',
      youtubeLink: json['youtubeLink']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
    'title': title.trim(),
    'workoutExerciseType': type,
    if (type == 'time') 'duration': durationSeconds ?? 30,
    if (type == 'set-reps') 'set': sets ?? 3,
    if (type == 'set-reps') 'reps': reps ?? 10,
    'restBetweenSet': restSeconds,
    'instruction': instruction.trim(),
    if (youtubeLink != null && youtubeLink!.trim().isNotEmpty)
      'youtubeLink': youtubeLink!.trim(),
    'commonMistakesToAvoid': <String>[],
    'breathingTips': <String>[],
    'focusArea': <Map<String, String>>[],
  };

  /// Returns an error message, or null when valid.
  String? validate() {
    if (title.trim().isEmpty) return 'Every exercise needs a name';
    if (instruction.trim().isEmpty) return 'Add instructions for "$title"';
    if (type == 'time' && (durationSeconds ?? 0) <= 0) {
      return 'Set a duration for "$title"';
    }
    if (type == 'set-reps' && ((sets ?? 0) <= 0 || (reps ?? 0) <= 0)) {
      return 'Set sets and reps for "$title"';
    }
    return null;
  }
}

@freezed
abstract class CoachDayDraft with _$CoachDayDraft {
  const factory CoachDayDraft({
    Object? localId,
    @Default([CoachExerciseDraft()]) List<CoachExerciseDraft> exercises,
  }) = _CoachDayDraft;
}

@freezed
abstract class CoachPlanDraft with _$CoachPlanDraft {
  const CoachPlanDraft._();

  const factory CoachPlanDraft({
    String? id,
    @Default('') String title,
    @Default('') String description,
    String? categoryId,
    @Default('beginner') String level,
    @Default(30) int durationMinutes,
    @Default(200) int calories,
    String? imageUrl,
    String? imagePublicId,
    @Default([CoachDayDraft()]) List<CoachDayDraft> days,
    @Default([]) List<String> assignedTo,
  }) = _CoachPlanDraft;

  factory CoachPlanDraft.fromJson(Map<String, dynamic> json) {
    final category = json['category'];
    final image = json['image'];
    return CoachPlanDraft(
      id: json['_id']?.toString(),
      title: json['title']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      categoryId: category is Map
          ? category['_id']?.toString()
          : category?.toString(),
      level: json['level']?.toString() ?? 'beginner',
      durationMinutes: (json['duration'] as num?)?.toInt() ?? 30,
      calories: (json['calories'] as num?)?.toInt() ?? 200,
      imageUrl: image is Map ? image['imageUrl']?.toString() : null,
      imagePublicId: image is Map ? image['publicId']?.toString() : null,
      days: (json['planRounds'] as List? ?? [])
          .whereType<Map>()
          .map(
            (day) => CoachDayDraft(
              exercises: (day['rounds'] as List? ?? [])
                  .whereType<Map>()
                  .map(
                    (r) => CoachExerciseDraft.fromJson(
                      Map<String, dynamic>.from(r),
                    ),
                  )
                  .toList(),
            ),
          )
          .toList(),
      assignedTo: (json['assignedTo'] as List? ?? [])
          .map((e) => e is Map ? e['_id'].toString() : e.toString())
          .toList(),
    );
  }

  int get roundsCount => days.fold<int>(
    0,
    (max, d) => d.exercises.length > max ? d.exercises.length : max,
  );

  Map<String, dynamic> toJson() => {
    'title': title.trim(),
    'description': description.trim(),
    'category': categoryId,
    'level': level,
    'duration': durationMinutes,
    'calories': calories,
    'roundsCount': roundsCount,
    'image': {'imageUrl': imageUrl, 'publicId': imagePublicId},
    'planRounds': days
        .map((d) => {'rounds': d.exercises.map((e) => e.toJson()).toList()})
        .toList(),
  };

  String? validate() {
    if (title.trim().isEmpty) return 'Give the plan a title';
    if (description.trim().isEmpty) return 'Add a short description';
    if (categoryId == null) return 'Choose a category';
    if (imageUrl == null || imagePublicId == null) {
      return 'Add a cover image';
    }
    if (days.isEmpty) return 'Add at least one day';
    for (var i = 0; i < days.length; i++) {
      if (days[i].exercises.isEmpty) return 'Day ${i + 1} has no exercises';
      for (final exercise in days[i].exercises) {
        final error = exercise.validate();
        if (error != null) return 'Day ${i + 1}: $error';
      }
    }
    return null;
  }
}

@freezed
abstract class CoachPlanSummary with _$CoachPlanSummary {
  const factory CoachPlanSummary({
    required String id,
    required String title,
    required String? imageUrl,
    required int days,
    required String level,
    required int assignedCount,
    required Map<String, dynamic> raw,
  }) = _CoachPlanSummary;

  factory CoachPlanSummary.fromJson(Map<String, dynamic> json) {
    final image = json['image'];
    return CoachPlanSummary(
      id: json['_id'].toString(),
      title: json['title']?.toString() ?? '',
      imageUrl: image is Map ? image['imageUrl']?.toString() : null,
      days: (json['planRounds'] as List? ?? []).length,
      level: json['level']?.toString() ?? '',
      assignedCount: (json['assignedTo'] as List? ?? []).length,
      raw: json,
    );
  }
}

@freezed
abstract class CoachClient with _$CoachClient {
  const factory CoachClient({
    required String id,
    required String name,
    String? image,
  }) = _CoachClient;

  factory CoachClient.fromJson(Map<String, dynamic> json) {
    final image = json['image'];
    final name = '${json['firstName'] ?? ''} ${json['lastName'] ?? ''}'.trim();
    return CoachClient(
      id: json['_id'].toString(),
      name: name.isEmpty ? (json['email']?.toString() ?? 'Client') : name,
      image: image is Map ? image['imageUrl']?.toString() : null,
    );
  }
}

@freezed
abstract class InactiveClient with _$InactiveClient {
  const factory InactiveClient({
    required CoachClient client,
    int? daysInactive,
    DateTime? lastActivityAt,
  }) = _InactiveClient;

  factory InactiveClient.fromJson(Map<String, dynamic> json) {
    return InactiveClient(
      client: CoachClient.fromJson(json),
      daysInactive: (json['daysInactive'] as num?)?.toInt(),
      lastActivityAt: DateTime.tryParse(
        json['lastActivityAt']?.toString() ?? '',
      ),
    );
  }
}
