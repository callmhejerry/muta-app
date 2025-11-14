import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/features/chats/domain/entities/chat_list_tile_entity.dart';

import 'chat_list_search_bloc_event.dart';
import 'chat_list_search_bloc_state.dart';

class ChatListSearchBloc
    extends Bloc<ChatListSearchBlocEvent, ChatListSearchBlocState> {
  ChatListSearchBloc({required List<ChatListTileEntity> allChats})
    : super(ChatListSearchBlocState(allChats: allChats, searchResult: [])) {
    on<ChatListSearchBlocEventSearchFor>(_searchFor);
  }

  void _searchFor(
    ChatListSearchBlocEventSearchFor event,
    Emitter<ChatListSearchBlocState> emit,
  ) {
    final chats = state.allChats;
    final searchResults =
        chats
            .where(
              (chat) =>
                  (chat.receiver.firstName?.toLowerCase().contains(
                        event.query.toLowerCase(),
                      ) ??
                      false) ||
                  (chat.receiver.lastName?.toLowerCase().contains(
                        event.query.toLowerCase(),
                      ) ??
                      false),
            )
            .toList();

    emit(state.copyWith(searchResult: searchResults));
  }
}
