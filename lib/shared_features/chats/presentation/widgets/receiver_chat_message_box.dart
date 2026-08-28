import 'package:flutter/material.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/shared_features/chats/presentation/widgets/sender_chat_message.dart';

import '../../domain/entities/chat_entity.dart';

class ReceiverChatMessageBox extends StatelessWidget {
  final ChatMessageEntity messageEntity;
  const ReceiverChatMessageBox({super.key, required this.messageEntity});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: messageEntity,
      builder: (context, child) {
        return Align(
          alignment: Alignment.centerLeft,
          child: Container(
            constraints: BoxConstraints(
              maxWidth: MediaQuery.sizeOf(context).width * (327 / 390),
            ),
            padding: EdgeInsets.only(top: 8, bottom: 13, left: 13, right: 13),
            decoration: BoxDecoration(
              color: Color(0xff2D4561),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(8),
                bottomRight: Radius.circular(8),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 6,
              children: [
                Text(
                  messageEntity.message,
                  style: AppText.smallText.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      formattedTimestamp(messageEntity.createdAt),
                      style: AppText.tinyText.copyWith(
                        color: Color(0xffB9D8FC),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
