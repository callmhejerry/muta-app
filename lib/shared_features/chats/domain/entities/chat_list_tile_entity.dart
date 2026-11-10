import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/shared_features/chats/domain/entities/chat_entity.dart';
import 'package:muta_app/user_app/features/user_profile/domain/entities/user_entity.dart';

class ChatListTileEntity extends ChangeNotifier {
  final String chatId;
  List<ChatMessageEntity>? chatMessages;
  int? unreadMessageCount;
  final UserEntity receiver;

  StateStatus stateStatus;
  String? errorMessage;
  dynamic error;
  DateTime? createdAt;

  Map<String, dynamic> toJson() {
    return {
      'chatId': chatId,
      'chatMessages': chatMessages?.map((message) => message.toJson()).toList(),
      'receiver': receiver.toJson(),
      'error': error,
      'errorMessage': errorMessage,
      'stateStatus': stateStatus.name,
      'unReadMessageCount': unreadMessageCount,
      'createdAt': createdAt?.toIso8601String(),
    };
  }

  void changeStateStatus(StateStatus stateStatus) {
    this.stateStatus = stateStatus;
    notifyListeners();
  }

  void setError({required String errorMessage, required dynamic e}) {
    this.errorMessage = errorMessage;
    error = e;
    stateStatus = StateStatus.error;
    notifyListeners();
  }

  factory ChatListTileEntity.fromJson(Map<String, dynamic> json) {
    return ChatListTileEntity(
      createdAt: DateTime.tryParse(json['createdAt'] ?? ''),
      receiver: UserEntity.fromJson(json['receiver']),
      unreadMessageCount: json['unReadMessageCount'],
      chatMessages: json['chatMessages'] == null
          ? null
          : ChatMessageEntity.fromList(json['chatMessages']),
      chatId: json['chatId'],
      stateStatus: StateStatus.values.byName(json['stateStatus']),
    );
  }

  ChatListTileEntity({
    required this.receiver,
    required this.chatMessages,
    required this.chatId,
    required this.createdAt,
    this.unreadMessageCount,
    this.stateStatus = StateStatus.initial,
  });

  DateTime? get latestMessageCreatedAt {
    if (chatMessages == null || chatMessages!.isEmpty) return null;
    DateTime latest = chatMessages!.first.createdAt;
    for (final message in chatMessages!.skip(1)) {
      if (message.createdAt.isAfter(latest)) {
        latest = message.createdAt;
      }
    }
    return latest.toLocal();
  }

  void updateUnreadMessageCount(int count) {
    if (count > 0) {
      unreadMessageCount = count;
    } else {
      unreadMessageCount = null;
    }
    // if (unreadMessageCount == null) {
    //   unreadMessageCount = count == 0 ? null : count;
    // } else {
    //   unreadMessageCount = count == 0 ? null : unreadMessageCount! + count;
    // }

    notifyListeners();
  }

  String get formattedTime {
    if (chatMessages == null || chatMessages!.isEmpty) return '';
    final latest = latestMessageCreatedAt;
    if (latest == null) return '';
    final createdAt = latest;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final messageDay = DateTime(createdAt.year, createdAt.month, createdAt.day);

    if (messageDay == today) {
      return DateFormat('h:mm a').format(createdAt);
    }

    final yesterday = today.subtract(Duration(days: 1));
    if (messageDay == yesterday) {
      return 'yesterday';
    }

    final day = createdAt.day;
    final suffix = _daySuffix(day);
    final weekday = DateFormat('EEE').format(createdAt);
    final month = DateFormat('MMM').format(createdAt);
    final buffer = StringBuffer('$day$suffix $weekday $month');

    if (createdAt.year != now.year) {
      buffer.write(' ${createdAt.year}');
    }

    return buffer.toString();
  }

  void updateChatMessages(List<ChatMessageEntity> messages) {
    if (chatMessages == null) {
      chatMessages = messages;
    } else {
      chatMessages!.addAll(messages);
    }
    notifyListeners();
  }

  void addToChatMessage(ChatMessageEntity message) {
    if (chatMessages == null) {
      chatMessages = [message];
    } else {
      chatMessages!.add(message);
    }
    notifyListeners();
  }

  void insert({required int index, required ChatMessageEntity message}) {
    if (chatMessages != null) {
      chatMessages!.insert(index, message);
      chatMessages = chatMessages!.toSet().toList();
    } else {
      chatMessages = [message];
    }
    notifyListeners();
  }
}

String _daySuffix(int day) {
  if (day >= 11 && day <= 13) {
    return 'th';
  }
  switch (day % 10) {
    case 1:
      return 'st';
    case 2:
      return 'nd';
    case 3:
      return 'rd';
    default:
      return 'th';
  }
}
