// import 'dart:async';

// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:muta_app/core/enums/state_status.dart';
// import 'package:muta_app/core/utils/show_toast.dart';
// import 'package:muta_app/features/chats/bloc/chat_bloc/chat_bloc_event.dart';
// import 'package:muta_app/features/chats/bloc/chat_bloc/chat_bloc_state.dart';
// import 'package:muta_app/features/chats/domain/entities/chat_entity.dart';
// import 'package:muta_app/features/chats/domain/entities/chat_list_tile_entity.dart';
// import 'package:muta_app/features/chats/domain/repository/chat_repository.dart';
// import 'package:muta_app/features/user_profile/domain/entities/user_entity.dart';
// import 'package:muta_app/features/user_profile/domain/repositories/user_repository.dart';
// import 'package:muta_app/locator.dart';

// class ChatBloc extends Bloc<ChatBlocEvent, ChatBlocState> {
//   final IChatRepository chatRepository;

//   late UserEntity currentUser;
//   late ChatListTileEntity chat;

//   StreamSubscription? incomingMessageSubscription;

//   ChatBloc({required this.chatRepository, required this.chat})
//     : super(
//         ChatBlocState(
//           chat: chat,
//           stateStatus: StateStatus.initial,
//           error: null,
//           errorMessage: null,
//         ),
//       ) {
//     on<ChatBlocEventSendMessage>(_sendMessage);
//     on<ChatBlocEventLoadNewMessage>(_loadNewMessage);
//     on<ChatBlocEventReceiveMessage>(_handleIncomingMessages);

//     registerListeners();
//     currentUser = sl.get<IUserRepository>().user!;
//   }

//   Future<void> _loadNewMessage(
//     ChatBlocEventLoadNewMessage event,
//     Emitter<ChatBlocState> emit,
//   ) async {
//     if (state.stateStatus == StateStatus.loading) return;
//     try {
//       emit(state.copyWith(stateStatus: StateStatus.loading));

//       final messages = await chatRepository.getLatestMessages(
//         chatId: chat.chatId,
//         afterTime: null,
//       );

//       state.chat.updateChatMessages(messages);

//       emit(state.copyWith(chat: state.chat, stateStatus: StateStatus.success));
//     } catch (e) {
//       emit(
//         state.copyWith(
//           error: e,
//           errorMessage: e.toString(),
//           stateStatus: StateStatus.error,
//         ),
//       );
//     }
//   }

//   void _handleIncomingMessages(
//     ChatBlocEventReceiveMessage event,
//     Emitter<ChatBlocState> emit,
//   ) {
//     // state.chat.insert(index: 0, message: event.chatMessage);
//     emit(state.copyWith(chat: state.chat));
//   }

//   void joinChat() {
//     chatRepository.joinChat(chatId: chat.chatId);
//   }

//   void _sendMessage(
//     ChatBlocEventSendMessage event,
//     Emitter<ChatBlocState> emit,
//   ) async {
//     final chatMessage = ChatMessageEntity(
//       chatId: chat.chatId,
//       createdAt: DateTime.now(),
//       id: '',
//       message: event.message,
//       senderId: currentUser.id,
//       messageStatus: ChatMessageStatus.sending,
//     );

//     state.chat.insert(index: 0, message: chatMessage);

//     emit(state.copyWith(chat: chat));

//     try {
//       final messageId = await chatRepository.sendMessage(
//         message: chatMessage,
//         roomId: chat.chatId,
//         receiverId: chat.receiver.id,
//       );

//       chatMessage.updateChatMessageStatus(
//         messageStatus: ChatMessageStatus.sent,
//         messageId: messageId,
//       );
//     } catch (e) {
//       chatMessage.updateChatMessageStatus(
//         messageStatus: ChatMessageStatus.failed,
//       );
//       showErrorMessage(e.toString(), title: "Failed to send message");
//     }
//   }

//   void registerListeners() {
//     incomingMessageSubscription = chatRepository
//         .incomingMessageStream(roomId: chat.chatId)
//         .listen((data) {
//           add(ChatBlocEventReceiveMessage(chatMessage: data));
//         });
//   }

//   @override
//   Future<void> close() {
//     incomingMessageSubscription?.cancel();
//     return super.close();
//   }
// }
