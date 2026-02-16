import 'package:muta_app/features/user_profile/entites/user_profile_entity.dart';

class CoachEntity {
  final String id;
  final String firstName;
  final String lastName;
  final String location;
  final String gender;
  final String? image;
  final CoachVerification coachVerification;
  final List<String> specialties;
  final int yoe;

  CoachEntity({
    required this.firstName,
    required this.gender,
    required this.id,
    required this.image,
    required this.coachVerification,
    required this.lastName,
    required this.location,
    required this.specialties,
    required this.yoe,
  });
}
