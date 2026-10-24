// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserProfileEntity _$UserProfileEntityFromJson(Map<String, dynamic> json) =>
    UserProfileEntity(
      gender: json['gender'] as String,
      age: json['age'] as String?,
      weight: json['weight'] as Map<String, dynamic>?,
      height: json['height'] as Map<String, dynamic>?,
      fitnessGoal: (json['fitnessGoal'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      fitnessLevel: $enumDecode(_$FitnessLevelEnumMap, json['fitnessLevel']),
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$UserProfileEntityToJson(UserProfileEntity instance) =>
    <String, dynamic>{
      'gender': instance.gender,
      'age': instance.age,
      'weight': instance.weight,
      'height': instance.height,
      'fitnessGoal': instance.fitnessGoal,
      'fitnessLevel': instance.fitnessLevel.toJson(),
      'runtimeType': instance.$type,
    };

const _$FitnessLevelEnumMap = {
  FitnessLevel.beginner: 'beginner',
  FitnessLevel.intermediate: 'intermediate',
  FitnessLevel.advanced: 'advanced',
};

CoachProfileEntity _$CoachProfileEntityFromJson(Map<String, dynamic> json) =>
    CoachProfileEntity(
      gender: json['gender'] as String,
      yearsOfExperience: json['yearsOfExperience'] as String,
      location: json['location'] as String,
      specialty: (json['specialty'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      coachVerification: json['coachVerification'] == null
          ? null
          : CoachVerification.fromJson(
              json['coachVerification'] as Map<String, dynamic>,
            ),
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$CoachProfileEntityToJson(CoachProfileEntity instance) =>
    <String, dynamic>{
      'gender': instance.gender,
      'yearsOfExperience': instance.yearsOfExperience,
      'location': instance.location,
      'specialty': instance.specialty,
      'coachVerification': instance.coachVerification?.toJson(),
      'runtimeType': instance.$type,
    };

_CoachVerification _$CoachVerificationFromJson(Map<String, dynamic> json) =>
    _CoachVerification(
      status: $enumDecode(_$CoachVerificationStatusEnumMap, json['status']),
      reviewedAt: json['reviewedAt'] as String?,
      submittedAt: json['submittedAt'] as String?,
      coachCertificate: json['coachCertificate'] == null
          ? null
          : VerificationDocument.fromJson(
              json['coachCertificate'] as Map<String, dynamic>,
            ),
      governmentIssuedId: json['governmentIssuedId'] == null
          ? null
          : VerificationDocument.fromJson(
              json['governmentIssuedId'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$CoachVerificationToJson(_CoachVerification instance) =>
    <String, dynamic>{
      'status': _$CoachVerificationStatusEnumMap[instance.status]!,
      'reviewedAt': instance.reviewedAt,
      'submittedAt': instance.submittedAt,
      'coachCertificate': instance.coachCertificate?.toJson(),
      'governmentIssuedId': instance.governmentIssuedId?.toJson(),
    };

const _$CoachVerificationStatusEnumMap = {
  CoachVerificationStatus.pending: 'pending',
  CoachVerificationStatus.accepted: 'accepted',
  CoachVerificationStatus.rejected: 'rejected',
};

_VerificationDocument _$VerificationDocumentFromJson(
  Map<String, dynamic> json,
) => _VerificationDocument(
  imageUrl: json['imageUrl'] as String?,
  publicId: json['publicId'] as String?,
);

Map<String, dynamic> _$VerificationDocumentToJson(
  _VerificationDocument instance,
) => <String, dynamic>{
  'imageUrl': instance.imageUrl,
  'publicId': instance.publicId,
};
