import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/features/chats/bloc/chat_bloc/chat_bloc.dart';
import 'package:muta_app/features/chats/bloc/chat_bloc/chat_bloc_event.dart';
import 'package:muta_app/features/chats/bloc/chat_bloc/chat_bloc_state.dart';
import 'package:muta_app/features/chats/presentation/screens/empty_chat_screen.dart';
import 'package:muta_app/features/chats/presentation/widgets/chat_screen_header.dart';
import 'package:muta_app/features/chats/presentation/widgets/sender_chat_message.dart';
import 'package:muta_app/features/forum/presentation/widgets/message_input_widget.dart';
import 'package:muta_app/features/user_profile/model/repository/user_repository.dart';
import 'package:muta_app/locator.dart';

import '../widgets/receiver_chat_message_box.dart';

class ChatScreen extends StatefulWidget {
  static const name = 'chat';
  static const path = '/chat';

  final String chatId;
  final String receiverName;
  final String receiverId;
  final bool isVerified;
  final String? image;

  const ChatScreen({
    super.key,
    required this.chatId,
    required this.image,
    required this.isVerified,
    required this.receiverId,
    required this.receiverName,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  late final ChatBloc chatBloc;
  late final TextEditingController messageController;
  late final String userId;

  @override
  void initState() {
    super.initState();
    messageController = TextEditingController();
    chatBloc = context.read<ChatBloc>();
    chatBloc.add(ChatBlocEventLoadNewMessage());
    userId = sl.get<UserRepository>().user!.id;
  }

  @override
  void dispose() {
    messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            ChatScreenHeader(
              receiverId: widget.receiverId,
              image: widget.image,
              isVerified: widget.isVerified,
              name: widget.receiverName,
            ),
            Expanded(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/chat-bg.png'),
                    fit: BoxFit.cover,
                  ),
                ),
                child: BlocBuilder<ChatBloc, ChatBlocState>(
                  builder: (context, state) {
                    if (state.messages.isNotEmpty) {
                      return ListView.separated(
                        reverse: true,
                        itemCount: state.messages.length,
                        separatorBuilder: (context, index) => Gap(12),
                        itemBuilder: (context, index) {
                          final message = state.messages[index];

                          if (message.senderId == userId) {
                            return SenderChatMessageBox(messageEntity: message);
                          }
                          return ReceiverChatMessageBox(messageEntity: message);
                        },
                        padding: EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 16,
                        ),
                      );
                    }
                    if (state.stateStatus == StateStatus.loading) {
                      return Center(
                        child: SpinKitFadingCircle(
                          color: AppColors.primaryColor,
                          size: 30,
                        ),
                      );
                    }

                    if (state.stateStatus == StateStatus.success &&
                        state.messages.isEmpty) {
                      return EmptyChatScreen();
                    }

                    if (state.stateStatus == StateStatus.error) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              state.errorMessage ?? 'Something went wrong',
                              textAlign: TextAlign.center,
                            ),
                            FilledButton(
                              onPressed: () {
                                chatBloc.add(ChatBlocEventLoadNewMessage());
                              },
                              child: Text("Try again"),
                            ),
                          ],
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
                    ChatBlocEventSendMessage(
                      message: messageController.text.trim(),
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
