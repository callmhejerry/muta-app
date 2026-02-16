import 'package:muta_app/features/user_profile/entites/user_profile_entity.dart';

class CoachResponseModel {
  final String id;
  final String email;
  final String? image;
  final List<String> specialty;
  final int yearsOfExperience;
  final String gender;
  final String? firstName;
  final String? lastName;
  final String? location;
  final CoachVerification coachVerification;

  CoachResponseModel({
    required this.email,
    required this.firstName,
    required this.gender,
    required this.id,
    required this.yearsOfExperience,
    required this.image,
    required this.lastName,
    required this.location,
    required this.specialty,
    required this.coachVerification,
  });

  factory CoachResponseModel.fromJson(Map<String, dynamic> json) {
    return CoachResponseModel(
      email: json['email'],
      firstName: json['firstName'],
      gender: json['gender'],
      id: json['_id'],
      yearsOfExperience: json['yearsOfExperience'],
      image: json['image']['imageUrl'],
      lastName: json['lastName'],
      location: json['location'],
      specialty: List<String>.from(json['specialty']),
      coachVerification: CoachVerification.fromJson(json['coachVerification']),
    );
  }

  static List<CoachResponseModel> fromList(List coaches) {
    return coaches.map((coach) => CoachResponseModel.fromJson(coach)).toList();
  }
}
