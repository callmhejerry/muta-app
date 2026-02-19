class AgoraTokenResponseDto {
  final String callId;
  final String channelId;
  final String token;
  final int agoraUid;
  final String jwtToken;

  AgoraTokenResponseDto({
    required this.agoraUid,
    required this.callId,
    required this.channelId,
    required this.jwtToken,
    required this.token,
  });

  factory AgoraTokenResponseDto.fromJson(Map<String, dynamic> json) {
    return AgoraTokenResponseDto(
      agoraUid: json['agoraUid'],
      callId: json['callId'],
      channelId: json['channelId'],
      jwtToken: json['jwtToken'],
      token: json['token'],
    );
  }
}
