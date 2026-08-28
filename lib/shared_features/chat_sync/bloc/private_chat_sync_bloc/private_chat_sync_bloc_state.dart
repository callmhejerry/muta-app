import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/shared_features/chats/domain/entities/chat_list_tile_entity.dart';

class PrivateChatSyncBlocState {
  final Map<String, ChatListTileEntity> privateChats;
  final StateStatus privateChatSyncStatus;
  final String? errorMessage;
  final dynamic error;

  PrivateChatSyncBlocState({
    required this.privateChats,
    required this.privateChatSyncStatus,
    required this.error,
    required this.errorMessage,
  });

  PrivateChatSyncBlocState copyWith({
    Map<String, ChatListTileEntity>? privateChats,
    StateStatus? privateChatSyncStatus,
    String? errorMessage,
    dynamic error,
  }) {
    return PrivateChatSyncBlocState(
      privateChats: privateChats ?? this.privateChats,
      privateChatSyncStatus:
          privateChatSyncStatus ?? this.privateChatSyncStatus,
      error: error ?? this.error,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  int get totalUnreadMessage {
    int totalUnreadMessages = 0;
    for (var chat in privateChats.values) {
      totalUnreadMessages += chat.unreadMessageCount ?? 0;
    }
    return totalUnreadMessages;
  }
}
