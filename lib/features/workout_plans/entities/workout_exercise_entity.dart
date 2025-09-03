enum WorkoutExerciseType { timeBased, repsBased }

class WorkoutExerciseEntity {
  final String id;
  final String name;
  final WorkoutExerciseType type;
  final String? animation;
  final String? ytLink;
  final int? durationInSecs;
  final int? reps;
  final String instruction;
  final List<WorkoutExerciseFocusArea> focusArea;
  final List<String> mistakesToAvoid;
  final List<String> breathingTips;
  final String status;
  final int? restBetweenSet;
  final int? set;
  final String? image;
  bool isCompleted;

  WorkoutExerciseEntity({
    required this.id,
    required this.image,
    required this.breathingTips,
    required this.durationInSecs,
    required this.focusArea,
    required this.instruction,
    required this.mistakesToAvoid,
    required this.name,
    required this.reps,
    required this.type,
    required this.status,
    required this.animation,
    required this.ytLink,
    required this.set,
    required this.restBetweenSet,
    required this.isCompleted,
  });

  static WorkoutExerciseEntity sample = WorkoutExerciseEntity(
    animation: 'plank.gif',
    image: null,
    id: '643f1c4e2b1c4e2b1c4e2b1c',
    restBetweenSet: 30,
    isCompleted: false,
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
      'Rounding your back — maintain a straight spine throughout the movement.',
      'Lifting your heels — keep both feet flat on the ground for balance and control.',
      'Going too shallow — aim for depth without compromising form.',
    ],
    name: 'bodyweight squats',
    reps: 0,
    type: WorkoutExerciseType.timeBased,
  );
}

class WorkoutExerciseFocusArea {
  final String title;
  final bool isSelected;

  WorkoutExerciseFocusArea({required this.isSelected, required this.title});

  static WorkoutExerciseFocusArea sample = WorkoutExerciseFocusArea(
    isSelected: true,
    title: "Chest",
  );

  static List<WorkoutExerciseFocusArea> sampleList =
      _focusArea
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
