import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/features/chats/bloc/chat_list_bloc/chat_list_bloc.dart';
import 'package:muta_app/features/chats/bloc/chat_list_bloc/chat_list_bloc_state.dart';
import 'package:muta_app/features/chats/domain/entities/chat_list_tile_entity.dart';
import 'package:muta_app/features/chats/presentation/widgets/chat_list_tile.dart';

class ChatListScreen extends StatefulWidget {
  static const coachName = 'coach-chat-list';
  static const coachPath = '/coach-chat-list';
  static const name = 'chat-list';
  static const path = '/chat-list';

  final bool showBackArrow;

  const ChatListScreen({super.key, this.showBackArrow = true});

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ChatListBloc>().getPrivateChats();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Chats'),
        leading:
            widget.showBackArrow
                ? IconButton(
                  onPressed: () {
                    context.pop();
                  },
                  icon: Icon(Icons.arrow_back),
                )
                : null,
      ),
      body: BlocBuilder<ChatListBloc, ChatListBlocState>(
        builder: (context, state) {
          if (state.stateStatus == StateStatus.loading) {
            return Center(
              child: SpinKitFadingCircle(
                color: AppColors.primaryColor,
                size: 40,

                itemSize: 5,
              ),
            );
          }
          if (state.chatLists != null && state.chatLists!.isNotEmpty) {
            return ListView.separated(
              itemBuilder: (context, index) {
                final chat = state.chatLists![index];
                return ChatListTile(chat: chat);
              },
              separatorBuilder: (context, index) => Gap(10),
              itemCount: state.chatLists!.length,
            );
          }

          if (state.stateStatus == StateStatus.error) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    state.errorMessage ?? 'Opps something went wrong',
                    textAlign: TextAlign.center,
                  ),
                  FilledButton(
                    onPressed: () {
                      context.read<ChatListBloc>().getPrivateChats();
                    },
                    child: Text('Try again'),
                  ),
                ],
              ),
            );
          }

          return SizedBox.shrink();
        },
      ),
    );
  }
}
