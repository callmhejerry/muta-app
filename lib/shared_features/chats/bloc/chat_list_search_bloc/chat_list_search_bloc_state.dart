import 'package:muta_app/shared_features/chats/domain/entities/chat_list_tile_entity.dart';

class ChatListSearchBlocState {
  final List<ChatListTileEntity> allChats;
  final List<ChatListTileEntity> searchResult;

  ChatListSearchBlocState({required this.allChats, required this.searchResult});

  ChatListSearchBlocState copyWith({
    List<ChatListTileEntity>? allChats,
    List<ChatListTileEntity>? searchResult,
  }) {
    return ChatListSearchBlocState(
      allChats: allChats ?? this.allChats,
      searchResult: searchResult ?? this.searchResult,
    );
  }
}
