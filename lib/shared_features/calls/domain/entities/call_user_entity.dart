import 'package:freezed_annotation/freezed_annotation.dart';

part 'call_user_entity.freezed.dart';
part 'call_user_entity.g.dart';

@freezed
abstract class CallUserEntity with _$CallUserEntity {
  const factory CallUserEntity({
    required String userId,
    required String userName,
    String? imageUrl,
  }) = _CallUserEntity;

  factory CallUserEntity.fromJson(Map<String, dynamic> json) =>
      _$CallUserEntityFromJson(json);
}
