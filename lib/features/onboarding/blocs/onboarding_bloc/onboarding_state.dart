import 'package:muta_app/core/enums/fitness_level.dart';

class OnboardingBlocState {
  final String? name;
  final String? gender;
  final int? age;
  final double? weight;
  final String? height;
  final List<String> fitnessGoal;
  final FitnessLevel fitnessLevel;
  final int? yearsOfExperience;
  final String? location;
  final List<String> specialty;

  final int currentPageIndex;

  const OnboardingBlocState({
    required this.age,
    required this.fitnessGoal,
    required this.fitnessLevel,
    required this.gender,
    required this.height,
    required this.name,
    required this.weight,
    required this.location,
    required this.specialty,
    required this.yearsOfExperience,
    required this.currentPageIndex,
  });

  OnboardingBlocState copyWith({
    String? name,
    String? gender,
    int? age,
    double? weight,
    String? height,
    List<String>? fitnessGoal,
    List<String>? specialty,
    FitnessLevel? fitnessLevel,
    int? currentPageIndex,
    int? yearsOfExperience,
    String? location,
  }) {
    return OnboardingBlocState(
      currentPageIndex: currentPageIndex ?? this.currentPageIndex,
      age: age ?? this.age,
      fitnessGoal: fitnessGoal ?? this.fitnessGoal,
      fitnessLevel: fitnessLevel ?? this.fitnessLevel,
      gender: gender ?? this.gender,
      height: height ?? this.height,
      name: name ?? this.name,
      yearsOfExperience: yearsOfExperience ?? this.yearsOfExperience,
      location: location ?? this.location,
      specialty: specialty ?? this.specialty,
      weight: weight ?? this.weight,
    );
  }
}
