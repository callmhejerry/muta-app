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
        context.pushNamed(ChatScreen.name);
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 14,
          children: [
            CircleAvatar(
              radius: 40 / 2,
              backgroundImage: AssetImage(
                chat.image ?? 'assets/images/avatar.png',
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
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
                                chat.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.brandBlack,
                                ),
                              ),
                            ),
                            if (chat.isVerified)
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
                  Text(
                    chat.lastMessage,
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
