import 'package:flutter/foundation.dart';
import 'package:muta_app/shared_features/forum/entity/forum_message_entity.dart';

import '../../../../user_app/features/user_profile/data/models/user_response_dto.dart';

class ForumMessageModel {
  final String id;
  final String roomId;
  final List<String> readBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String messageType;
  final UserResponseDto sender;
  final String message;
  final int likesCount;
  final bool isLikedByMe;

  ForumMessageModel({
    required this.id,
    required this.roomId,
    required this.readBy,
    required this.createdAt,
    required this.updatedAt,
    required this.messageType,
    required this.sender,
    required this.message,
    required this.likesCount,
    required this.isLikedByMe,
  });

  factory ForumMessageModel.fromJson(Map<String, dynamic> json) {
    final UserResponseDto? sender = switch (json['senderId']) {
      // Defaults: some endpoints only send name/email/image for the author,
      // and the strict parser threw, so the forum failed to load.
      Map<String, dynamic> value => UserResponseDto.fromJson({
        'status': 'active',
        'email': '',
        'isRegistrationComplete': true,
        'isVerified': true,
        'userType': 'user',
        ...value,
      }),
      _ => null,
    };

    if (sender == null) {
      throw Exception("Forum message Sender is null");
    }

    final List<String> readyBy = switch (json['readBy']) {
      List<Map<String, dynamic>> value => List<Map<String, dynamic>>.from(
        value,
      ).map<String>((rb) => rb['_id']).toList(),
      List<String> value => value,
      _ => [],
    };

    return ForumMessageModel(
      likesCount: json['likeCount'] ?? 0,
      createdAt: DateTime.parse(json['createdAt']).toLocal(),
      id: json['_id'] ?? '',
      messageType: json['type'] ?? 'text',
      message: json['message'] ?? '',
      sender: sender,
      readBy: readyBy,
      roomId: json['roomId'] ?? '',
      isLikedByMe: json['isLikedByMe'] ?? false,
      updatedAt: DateTime.parse(json['updatedAt']).toLocal(),
    );
  }

  /// Skips a message that can't be parsed (e.g. its author deleted their
  /// account) instead of failing the whole forum.
  static List<ForumMessageModel> fromList(List messages) {
    final result = <ForumMessageModel>[];
    for (final m in messages) {
      try {
        result.add(ForumMessageModel.fromJson(Map<String, dynamic>.from(m)));
      } catch (e) {
        debugPrint('Skipping forum message: $e');
      }
    }
    return result;
  }

  ForumMessageEntity toEntity() {
    return ForumMessageEntity(
      forumId: roomId,
      id: id,
      content: message,
      createdAt: createdAt,
      author: sender.toUserEntity(),
      reactionsCount: likesCount,
      messageStatus: ForumMessageEntityStatus.sent,
    );
  }

  ForumMessageModel copyWith({String? message}) {
    return ForumMessageModel(
      id: id,
      roomId: roomId,
      readBy: readBy,
      createdAt: createdAt,
      updatedAt: updatedAt,
      messageType: messageType,
      sender: sender,
      message: message ?? this.message,
      likesCount: likesCount,
      isLikedByMe: isLikedByMe,
    );
  }
}
