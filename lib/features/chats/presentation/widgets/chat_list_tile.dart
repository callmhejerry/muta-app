import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/chats/domain/entities/chat_list_tile_entity.dart';
import 'package:muta_app/features/chats/presentation/screens/chat_screen.dart';

class ChatListTile extends StatelessWidget {
  final ChatListTileEntity chat;
  const ChatListTile({super.key, required this.chat});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.pushNamed(
          ChatScreen.name,
          extra: {
            'receiverId': chat.receiverId,
            'receiverName': chat.receiverName,
            'isVerified': chat.isVerified,
            'chatId': chat.chatId,
            'image': chat.image,
          },
        );
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,

          spacing: 14,
          children: [
            CircleAvatar(
              radius: 40 / 2,
              backgroundImage:
                  chat.image != null
                      ? Image(
                        image: CachedNetworkImageProvider(chat.image!),
                        errorBuilder:
                            (context, error, stackTrace) =>
                                Image.asset('assets/images/avatar.png'),
                      ).image
                      : AssetImage('assets/images/avatar.png'),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                // mainAxisAlignment: MainAxisAlignment.center,
                spacing: 2,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Row(
                          spacing: 4,
                          children: [
                            Flexible(
                              child: Text(
                                chat.receiverName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.brandBlack,
                                ),
                              ),
                            ),
                            if (chat.isVerified == true)
                              Icon(
                                Icons.verified,
                                color: AppColors.secondaryColor,
                                size: 16,
                              ),
                          ],
                        ),
                      ),
                      Gap(20),
                      Text(
                        chat.formattedTime,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  if (chat.lastMessage != null)
                    Text(
                      chat.lastMessage!,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.tinyText,
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
