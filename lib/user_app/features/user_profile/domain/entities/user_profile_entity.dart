import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:muta_app/core/enums/fitness_level.dart';
import 'package:muta_app/core/utils/calculate_bmi.dart';

part 'user_profile_entity.freezed.dart';
part 'user_profile_entity.g.dart';

@freezed
abstract class ProfileEntity with _$ProfileEntity {
  const ProfileEntity._();

  const factory ProfileEntity.userProfile({
    required String gender,
    String? age,
    Map<String, dynamic>? weight,
    Map<String, dynamic>? height,
    required List<String> fitnessGoal,
    required FitnessLevel fitnessLevel,
  }) = UserProfileEntity;

  const factory ProfileEntity.coachProfile({
    required String gender,
    required String yearsOfExperience,
    required String location,
    required List<String> specialty,
    CoachVerification? coachVerification,
  }) = CoachProfileEntity;

  factory ProfileEntity.fromJson(Map<String, dynamic> json) => _$ProfileEntityFromJson(json);

    String? bmi() {
    return mapOrNull(
      userProfile: (profile) {
        if (profile.weight == null) return null;
        if (profile.height == null) return null;
        if (profile.weight!['value'] == null) return null;
        if (profile.height!['value'] == null) return null;
        return calculateBMI(
          profile.height!['value'].toString(),
          profile.weight!['value'].toString(),
        );
      },
    );
  }
}

enum CoachVerificationStatus { pending, accepted, rejected }

@freezed
abstract class CoachVerification with _$CoachVerification {
  const factory CoachVerification({
    required CoachVerificationStatus status,
    String? reviewedAt,
    String? submittedAt,
    VerificationDocument? coachCertificate,
    VerificationDocument? governmentIssuedId,
  }) = _CoachVerification;

  factory CoachVerification.fromJson(Map<String, dynamic> json) =>
      _$CoachVerificationFromJson(json);
}

@freezed
abstract class VerificationDocument with _$VerificationDocument {
  const factory VerificationDocument({
    String? imageUrl,
    String? publicId,
  }) = _VerificationDocument;

  factory VerificationDocument.fromJson(Map<String, dynamic> json) =>
      _$VerificationDocumentFromJson(json);
}
