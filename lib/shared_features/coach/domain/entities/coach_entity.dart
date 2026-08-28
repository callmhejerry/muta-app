import 'package:freezed_annotation/freezed_annotation.dart';

part 'coach_entity.freezed.dart';
part 'coach_entity.g.dart';

@freezed
abstract class CoachEntity with _$CoachEntity {
  const factory CoachEntity({
    required String id,
    required String firstName,
    required String lastName,
    required String location,
    required String gender,
    String? image,
    required List<String> specialties,
    required int yoe,
    required bool isVerified,
  }) = _CoachEntity;

  factory CoachEntity.fromJson(Map<String, dynamic> json) => _$CoachEntityFromJson(json);
}
