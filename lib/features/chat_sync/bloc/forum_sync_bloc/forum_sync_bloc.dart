import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/client/web_socket_client.dart';
import 'package:muta_app/features/chat_sync/bloc/forum_sync_bloc/forum_sync_bloc_event.dart';
import 'package:muta_app/features/chat_sync/bloc/forum_sync_bloc/forum_sync_bloc_state.dart';
import 'package:muta_app/features/chats/domain/repository/chat_repository.dart';
import 'package:muta_app/features/forum/data/repository/forum_repository.dart';

class ForumSyncBloc extends Bloc<ForumSyncBlocEvent, ForumSyncBlocState> {
  IChatRepository chatRepository;
  ForumRepository forumRepository;
  WebSocketClient webSocketClient;
  ForumSyncBloc({
    required this.chatRepository,
    required this.forumRepository,
    required this.webSocketClient,
  }) : super(ForumSyncBlocState()) {
    on<ForumSyncBlocEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
