import 'package:freezed_annotation/freezed_annotation.dart';

part 'agora_token_response_dto.freezed.dart';
part 'agora_token_response_dto.g.dart';

@Freezed(toJson: false)
abstract class AgoraTokenResponseDto with _$AgoraTokenResponseDto {
  const factory AgoraTokenResponseDto({
    @JsonKey(name: 'uid') required String token,
    required String channelName,
    required int agoraUid,
  }) = _AgoraTokenResponseDto;

  factory AgoraTokenResponseDto.fromJson(Map<String, dynamic> json) => _$AgoraTokenResponseDtoFromJson(json);
}
