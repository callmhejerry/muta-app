class PrivateChatResponseDto {
  final String id;
  final List<PrivateChatRecipientResponseDto> pariticipants;

  PrivateChatResponseDto({required this.id, required this.pariticipants});

  factory PrivateChatResponseDto.fromJson(Map<String, dynamic> json) {
    return PrivateChatResponseDto(
      id: json['_id'],
      pariticipants: PrivateChatRecipientResponseDto.toList(
        json['participants'],
      ),
    );
  }

  static List<PrivateChatResponseDto> toList(List chats) {
    return chats.map((chat) => PrivateChatResponseDto.fromJson(chat)).toList();
  }
}

class PrivateChatRecipientResponseDto {
  final String id;
  final String firstName;
  final String email;
  final String gender;
  final String userType;
  final String lastName;
  final String? image;
  final bool? isVerified;

  PrivateChatRecipientResponseDto({
    required this.email,
    required this.firstName,
    required this.gender,
    required this.id,
    required this.image,
    required this.lastName,
    required this.userType,
    required this.isVerified,
  });

  factory PrivateChatRecipientResponseDto.fromJson(Map<String, dynamic> json) {
    return PrivateChatRecipientResponseDto(
      email: json['email'],
      firstName: json['firstName'] ?? '',
      gender: json['gender'] ?? '',
      id: json['_id'],
      isVerified: json['isVerified'],
      userType: json['userType'],
      image: json['image']['imageUrl'],
      lastName: json['lastName'] ?? '',
    );
  }

  static List<PrivateChatRecipientResponseDto> toList(List participants) {
    return participants
        .map((p) => PrivateChatRecipientResponseDto.fromJson(p))
        .toList();
  }
}
