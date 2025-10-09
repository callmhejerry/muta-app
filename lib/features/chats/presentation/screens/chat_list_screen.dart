import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/features/chats/domain/entities/chat_list_tile_entity.dart';
import 'package:muta_app/features/chats/presentation/widgets/chat_list_tile.dart';

class ChatListScreen extends StatelessWidget {
  static const coachName = 'coach-chat-list';
  static const coachPath = '/coach-chat-list';
  static const name = 'chat-list';
  static const path = '/chat-list';

  final bool showBackArrow;

  const ChatListScreen({super.key, this.showBackArrow = true});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Chats'),
        leading:
            showBackArrow
                ? IconButton(
                  onPressed: () {
                    context.pop();
                  },
                  icon: Icon(Icons.arrow_back),
                )
                : null,
      ),
      body: ListView.separated(
        itemBuilder: (context, index) {
          final chat = ChatListTileEntity.sampleData()[index];
          return ChatListTile(chat: chat);
        },
        separatorBuilder: (context, index) => Gap(10),
        itemCount: ChatListTileEntity.sampleData().length,
      ),
    );
  }
}
