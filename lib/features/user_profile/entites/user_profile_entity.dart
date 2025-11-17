import 'package:muta_app/core/enums/fitness_level.dart';
import 'package:muta_app/core/utils/calculate_bmi.dart';

abstract class ProfileEntity {
  final String gender;

  ProfileEntity({required this.gender});
  static ProfileEntity get sample {
    throw UnimplementedError(
      'Concrete subclasses must provide their own static "identifier"',
    );
  }

  Map<String, dynamic> toJson();
}

class UserProfileEntity extends ProfileEntity {
  final String? age;
  final Map<String, dynamic>? weight;
  final Map<String, dynamic>? height;

  final List<String> fitnessGoal;
  final FitnessLevel fitnessLevel;

  String? bmi() {
    if (weight == null) return null;
    if (height == null) return null;
    if (weight!['value'] == null) return null;
    if (height!['value'] == null) return null;
    return calculateBMI(
      height!['value'].toString(),
      weight!["value"].toString(),
    );
  }

  UserProfileEntity({
    required this.age,
    required this.fitnessGoal,
    required this.fitnessLevel,
    required super.gender,
    required this.height,
    required this.weight,
  });

  factory UserProfileEntity.fromJson(Map<String, dynamic> json) {
    return UserProfileEntity(
      age: json['age'],
      fitnessGoal: List<String>.from(json['fitnessGoal']),
      fitnessLevel: FitnessLevel.fromJson(json['fitnessLevel']),
      gender: json['gender'],
      height: json['height'],
      weight: json['weight'],
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'age': age,
      'fitnessGoal': fitnessGoal,
      'fitnessLevel': fitnessLevel.toJson(),
      'gender': gender,
      'height': height,
      'weight': weight,
    };
  }

  static UserProfileEntity sample = UserProfileEntity(
    age: "23",
    fitnessGoal: ["Body Building"],
    fitnessLevel: FitnessLevel.advanced,
    gender: "male",
    height: {'value': "6'1", 'unit': 'ft'},
    weight: {"value": "70", "unit": "kg"},
  );
}

class CoachProfileEntity extends ProfileEntity {
  final String yearsOfExperience;
  final String location;
  final List<String> specialty;

  CoachProfileEntity({
    required super.gender,
    required this.location,
    required this.specialty,
    required this.yearsOfExperience,
  });

  factory CoachProfileEntity.fromJson(Map<String, dynamic> json) {
    return CoachProfileEntity(
      gender: json['gender'],
      location: json['location'],
      specialty: List<String>.from(json['specialty']),
      yearsOfExperience: json['yearsOfExperience'],
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'gender': gender,
      'location': location,
      'specialty': specialty,
      'yearsOfExperience': yearsOfExperience,
    };
  }

  static CoachProfileEntity sample = CoachProfileEntity(
    gender: 'male',
    location: 'Lagos',
    specialty: ['body building', 'weight lifting'],
    yearsOfExperience: '5',
  );
}
