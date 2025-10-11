import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/constants.dart';
import 'package:muta_app/features/chat_sync/chat_sync_bloc/chat_sync_bloc_event.dart';
import 'package:muta_app/features/chat_sync/chat_sync_bloc/chat_sync_state.dart';
import 'package:muta_app/features/chats/domain/repository/chat_repository.dart';
import 'package:muta_app/features/forum/data/repository/forum_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ChatSyncBloc extends Bloc<ChatSyncBlocEvent, ChatSyncState> {
  final ForumRepository forumRepository;
  final IChatRepository chatRepository;

  ChatSyncBloc({required this.forumRepository, required this.chatRepository})
    : super(
        ChatSyncState(
          forumMessages: {},
          privateMessages: {},
          isSyncingForumChat: false,
          isSyncingPrivateChat: false,
        ),
      ) {
    on<ChatSyncBlocEventSyncForumChat>(_onSyncForumChat);
    on<ChatSyncBlocEventSyncPrivateChat>(_onSyncPrivateChat);
  }

  void _onSyncPrivateChat(
    ChatSyncBlocEventSyncPrivateChat event,
    Emitter<ChatSyncState> emit,
  ) async {
    if (state.isSyncingPrivateChat) return;
    state.isSyncingPrivateChat = true;
    emit(state);

    try {} catch (e) {}
  }

  void _onSyncForumChat(
    ChatSyncBlocEventSyncForumChat event,
    Emitter<ChatSyncState> emit,
  ) async {
    if (state.isSyncingForumChat) return;
    state.isSyncingForumChat = true;
    emit(state);

    try {
      final forum = await forumRepository.getForum();
      final sharedPref = await SharedPreferences.getInstance();

      final lastSavedForumMessage = sharedPref.getString(
        Constants.forumLastSavedMessageKey(forum.id),
      );

      final forumRecentMessages = await forumRepository.getLatestMessages(
        groupId: forum.id,
        afterTime: lastSavedForumMessage,
      );

      if (state.forumMessages.containsKey(forum.id)) {
        state.forumMessages[forum.id]!.addAll(forumRecentMessages);
      } else {
        state.forumMessages[forum.id] = forumRecentMessages;
      }
      emit(state..isSyncingForumChat = false);
    } catch (e) {
      emit(state..isSyncingForumChat = false);
    }
  }
}
