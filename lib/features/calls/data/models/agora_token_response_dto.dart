import 'package:json_annotation/json_annotation.dart';

part 'agora_token_response_dto.g.dart';

@JsonSerializable(createToJson: false)
class AgoraTokenResponseDto {
  @JsonKey(name: 'uid')
  final String token;
  final String channelName;
  final int agoraUid;

  AgoraTokenResponseDto({
    required this.token,
    required this.channelName,
    required this.agoraUid,
  });

  factory AgoraTokenResponseDto.fromJson(Map<String, dynamic> json) => _$AgoraTokenResponseDtoFromJson(json);
}
