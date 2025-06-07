import 'package:muta_app/features/user_profile/model/dto/user_response_dto.dart';

class LoginResponseDto {
  final String token;
  final UserResponseDto user;

  LoginResponseDto({required this.token, required this.user});

  factory LoginResponseDto.fromJson(Map<String, dynamic> json) {
    return LoginResponseDto(
      token: json['message'],
      user: UserResponseDto.fromJson(json['user']),
    );
  }
}
