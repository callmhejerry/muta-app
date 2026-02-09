import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/chats/domain/entities/chat_list_tile_entity.dart';
import 'package:muta_app/features/chats/presentation/screens/chat_screen.dart';
import 'package:muta_app/features/user_profile/entites/user_profile_entity.dart';

class ChatListTile extends StatelessWidget {
  final ChatListTileEntity chat;
  const ChatListTile({super.key, required this.chat});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: chat,
      builder: (context, child) {
        return InkWell(
          onTap: () {
            context.pushNamed(
              ChatScreen.name,
              queryParameters: {'chatId': chat.chatId},
            );
          },
          child: Container(
            color: chat.unreadMessageCount != null ? Color(0xffEFF6FF) : null,
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 14,
              children: [
                CircleAvatar(
                  radius: 40 / 2,
                  backgroundImage: chat.receiver.image?.imageUrl != null
                      ? Image(
                          image: CachedNetworkImageProvider(
                            chat.receiver.image!.imageUrl!,
                          ),
                          errorBuilder: (context, error, stackTrace) =>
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
                                    '${chat.receiver.firstName} ${chat.receiver.lastName}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.brandBlack,
                                    ),
                                  ),
                                ),
                                if (chat.receiver.profileEntity
                                        is CoachProfileEntity &&
                                    (chat.receiver.profileEntity
                                                as CoachProfileEntity)
                                            .coachVerification
                                            .status ==
                                        .accepted)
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
                      if (chat.chatMessages != null &&
                          chat.chatMessages!.isNotEmpty)
                        Row(
                          spacing: chat.unreadMessageCount != null ? 12 : 0,
                          children: [
                            Text(
                              chat.chatMessages!.first.message,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: AppText.tinyText,
                            ),
                            if (chat.unreadMessageCount != null) ...[
                              Spacer(),
                              Badge.count(count: chat.unreadMessageCount!),
                            ],
                          ],
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
