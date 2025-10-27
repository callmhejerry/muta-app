import 'package:muta_app/features/user_profile/model/dto/user_response_dto.dart'
    show UserResponseDto;

class PrivateChatResponseDto {
  final String id;
  final List<UserResponseDto> pariticipants;

  PrivateChatResponseDto({required this.id, required this.pariticipants});

  factory PrivateChatResponseDto.fromJson(Map<String, dynamic> json) {
    return PrivateChatResponseDto(
      id: json['_id'],
      pariticipants: UserResponseDto.toList(json['participants']),
    );
  }

  static List<PrivateChatResponseDto> toList(List chats) {
    return chats.map((chat) => PrivateChatResponseDto.fromJson(chat)).toList();
  }
}
