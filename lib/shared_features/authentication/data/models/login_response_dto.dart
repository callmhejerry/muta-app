import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:muta_app/user_app/features/user_profile/data/models/user_response_dto.dart';

part 'login_response_dto.freezed.dart';
part 'login_response_dto.g.dart';

@Freezed(toJson: false)
abstract class LoginResponseDto with _$LoginResponseDto {
  const factory LoginResponseDto({
    @JsonKey(name: 'message') required String token,
    required UserResponseDto user,
  }) = _LoginResponseDto;

  factory LoginResponseDto.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseDtoFromJson(json);
}
