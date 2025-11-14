import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/client/web_socket_client.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/chat_sync/bloc/private_chat_sync_bloc/private_chat_sync_bloc.dart';
import 'package:muta_app/features/chat_sync/bloc/private_chat_sync_bloc/private_chat_sync_bloc_event.dart';
import 'package:muta_app/features/chats/domain/entities/chat_list_tile_entity.dart';
import 'package:muta_app/features/chats/presentation/screens/empty_chat_screen.dart';
import 'package:muta_app/features/chats/presentation/widgets/chat_screen_header.dart';
import 'package:muta_app/features/chats/presentation/widgets/sender_chat_message.dart';
import 'package:muta_app/features/forum/presentation/widgets/message_input_widget.dart';
import 'package:muta_app/features/user_profile/model/repository/user_repository.dart';
import 'package:muta_app/locator.dart';
import 'package:shimmer/shimmer.dart';
import '../widgets/receiver_chat_message_box.dart';

class ChatScreen extends StatefulWidget {
  static const name = 'chat';
  static const path = '/chat';

  final String chatId;

  const ChatScreen({super.key, required this.chatId});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  late final PrivateChatSyncBloc chatBloc;
  late final ChatListTileEntity? chat;
  late final TextEditingController messageController;
  late final String userId;

  @override
  void initState() {
    super.initState();
    chatBloc = context.read<PrivateChatSyncBloc>();
    chat = chatBloc.state.privateChats[widget.chatId]!;
    messageController = TextEditingController();
    userId = sl.get<UserRepository>().user!.id;
  }

  @override
  void dispose() {
    messageController.dispose();
    if (chat != null) {
      chatBloc.add(
        PrivateChatSyncBlocEventMarkMessagesAsRead(chatId: chat!.chatId),
      );
    }

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
          chat == null
              ? Center(child: Text("Couldn't find chat"))
              : SafeArea(
                child: Column(
                  children: [
                    StreamBuilder(
                      stream:
                          sl
                              .get<WebSocketClient>()
                              .websocketConnectionStateStream,
                      builder: (context, asyncSnapshot) {
                        switch (asyncSnapshot.data) {
                          case WebsocketConnectionState.connecting:
                          case WebsocketConnectionState.reconnecting:
                            return Row(
                              spacing: 8,
                              children: [
                                SpinKitFadingCircle(
                                  color: AppColors.primaryColor,
                                  size: 18,
                                ),
                                Text("Connecting...", style: AppText.smallText),
                              ],
                            );

                          default:
                            return ChatScreenHeader(user: chat!.receiver);
                        }
                      },
                    ),
                    Expanded(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage('assets/images/chat-bg.png'),
                            fit: BoxFit.cover,
                          ),
                        ),
                        child: ListenableBuilder(
                          listenable: chat!,
                          builder: (context, _) {
                            if (chat!.stateStatus == StateStatus.loading &&
                                chat!.chatMessages == null) {
                              return const _ChatMessagesLoadingSkeleton();
                            }
                            if (chat!.chatMessages != null &&
                                chat!.chatMessages!.isNotEmpty) {
                              return ListView.separated(
                                reverse: true,
                                itemCount: chat!.chatMessages!.length,
                                separatorBuilder: (context, index) => Gap(12),
                                itemBuilder: (context, index) {
                                  final message = chat!.chatMessages![index];

                                  if (message.senderId == userId) {
                                    return SenderChatMessageBox(
                                      messageEntity: message,
                                    );
                                  }
                                  return ReceiverChatMessageBox(
                                    messageEntity: message,
                                  );
                                },
                                padding: EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 16,
                                ),
                              );
                            }

                            if (chat!.chatMessages != null &&
                                chat!.chatMessages!.isEmpty) {
                              return EmptyChatScreen();
                            }

                            if (chat!.stateStatus == StateStatus.error) {
                              return Center(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 20.0,
                                  ),
                                  child: Column(
                                    spacing: 10,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        chat!.errorMessage ??
                                            'Something went wrong',
                                        textAlign: TextAlign.center,
                                      ),
                                      FilledButton(
                                        style: FilledButton.styleFrom(
                                          backgroundColor:
                                              AppColors.primaryColor,
                                        ),
                                        onPressed: () {
                                          chatBloc.add(
                                            PrivateChatSyncBlocEventSyncPrivateChatMessages(
                                              privateChat: chat!,
                                            ),
                                          );
                                        },
                                        child: Text("Try again"),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }

                            return SizedBox();
                          },
                        ),
                      ),
                    ),
                    MessageInput(
                      messageController: messageController,
                      messageFocusNode: null,
                      onSend: () {
                        if (messageController.text.trim().isNotEmpty) {
                          chatBloc.add(
                            PrivateChatSyncBlocEventSendChatMessage(
                              message: messageController.text.trim(),
                              chatId: chat!.chatId,
                              receiverId: chat!.receiver.id,
                            ),
                          );
                          messageController.clear();
                        }
                      },

                      isLoading: false,
                    ),
                  ],
                ),
              ),
    );
  }
}

class _ChatMessagesLoadingSkeleton extends StatelessWidget {
  const _ChatMessagesLoadingSkeleton();

  @override
  Widget build(BuildContext context) {
    final baseColor = Colors.grey.shade300;
    final highlightColor = Colors.grey.shade100;
    final bubbleWidthOptions = [0.55, 0.68, 0.62, 0.8];
    final bubbleHeights = [48.0, 56.0, 44.0, 52.0];

    return ListView.separated(
      reverse: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      itemCount: 6,
      separatorBuilder: (_, __) => const Gap(12),
      itemBuilder: (context, index) {
        final isSender = index.isEven;
        final widthFactor =
            bubbleWidthOptions[index % bubbleWidthOptions.length];
        final height = bubbleHeights[index % bubbleHeights.length];

        return Align(
          alignment: isSender ? Alignment.centerRight : Alignment.centerLeft,
          child: FractionallySizedBox(
            widthFactor: widthFactor,
            child: Shimmer.fromColors(
              baseColor: baseColor,
              highlightColor: highlightColor,
              child: Container(
                height: height,
                decoration: BoxDecoration(
                  color: baseColor,
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
