import 'package:muta_app/features/user_profile/model/dto/user_response_dto.dart'
    show UserResponseDto;

class PrivateChatResponseDto {
  final String id;
  final List<UserResponseDto> pariticipants;
  final DateTime? createdAt;

  PrivateChatResponseDto({
    required this.id,
    required this.pariticipants,
    required this.createdAt,
  });

  factory PrivateChatResponseDto.fromJson(Map<String, dynamic> json) {
    return PrivateChatResponseDto(
      id: json['_id'],
      createdAt:
          json['createdAt'] != null
              ? DateTime.tryParse(json['createdAt'])
              : null,
      pariticipants: UserResponseDto.toList(json['participants']),
    );
  }

  static List<PrivateChatResponseDto> toList(List chats) {
    return chats.map((chat) => PrivateChatResponseDto.fromJson(chat)).toList();
  }
}
