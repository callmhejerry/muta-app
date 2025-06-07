import 'package:muta_app/core/enums/fitness_level.dart';

class OnboardingBlocState {
  final String? name;
  final String? gender;
  final int? age;
  final double? weight;
  final String? height;
  final List<String> fitnessGoal;
  final FitnessLevel fitnessLevel;

  final int currentPageIndex;

  const OnboardingBlocState({
    required this.age,
    required this.fitnessGoal,
    required this.fitnessLevel,
    required this.gender,
    required this.height,
    required this.name,
    required this.weight,
    required this.currentPageIndex,
  });

  OnboardingBlocState copyWith({
    String? name,
    String? gender,
    int? age,
    double? weight,
    String? height,
    List<String>? fitnessGoal,
    FitnessLevel? fitnessLevel,
    int? currentPageIndex,
  }) {
    return OnboardingBlocState(
      currentPageIndex: currentPageIndex ?? this.currentPageIndex,
      age: age ?? this.age,
      fitnessGoal: fitnessGoal ?? this.fitnessGoal,
      fitnessLevel: fitnessLevel ?? this.fitnessLevel,
      gender: gender ?? this.gender,
      height: height ?? this.height,
      name: name ?? this.name,
      weight: weight ?? this.weight,
    );
  }
}
