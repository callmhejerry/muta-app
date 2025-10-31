import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/int_extention.dart';
import 'package:muta_app/features/chat_sync/bloc/forum_sync_bloc/forum_sync_bloc.dart';
import 'package:muta_app/features/forum/entity/forum_message_entity.dart';
import 'package:muta_app/features/forum/entity/grouped_messages.dart';
import 'package:muta_app/features/forum/presentation/widgets/forum_time_header.dart';
import 'package:muta_app/features/user_profile/model/repository/user_repository.dart';
import 'package:muta_app/locator.dart';
import 'package:provider/provider.dart';

import '../../../chat_sync/bloc/forum_sync_bloc/forum_sync_bloc_event.dart';

class MessageGroup extends StatelessWidget {
  final GroupedMessages groupedMessages;
  final Function(ForumMessageEntity) onLike;

  const MessageGroup({
    super.key,
    required this.groupedMessages,
    required this.onLike,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        // Date header
        ForumTimeHeader(
          isNew: groupedMessages.isNew,
          date: _formatDate(groupedMessages.date),
        ),
        // Messages
        ...groupedMessages.messages.reversed.map(
          (message) => Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: ForumMessageWidget(
              message: message,
              onLike: () {
                context.read<ForumSyncBloc>().add(
                  ForumSyncBlocEventToggleLikeMessage(message: message),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final messageDate = DateTime(date.year, date.month, date.day);

    if (messageDate == today) {
      return 'Today';
    } else if (messageDate == yesterday) {
      return 'Yesterday';
    }

    return DateFormat('MMMM d, yyyy').format(date);
  }
}

class ForumMessageWidget extends StatelessWidget {
  final ForumMessageEntity message;
  final VoidCallback onLike;
  const ForumMessageWidget({
    super.key,
    required this.message,
    required this.onLike,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: message,
      builder: (context, _) {
        return InkWell(
          onDoubleTap: onLike,
          onTap: () {
            if (message.messageStatus == ForumMessageEntityStatus.failed) {
              context.read<ForumSyncBloc>().add(
                ForumSyncBlocEventResendMessage(forumMessageEntity: message),
              );
            }
          },
          child: Row(
            children: [
              if (message.messageStatus == ForumMessageEntityStatus.failed)
                Icon(Icons.error_rounded, color: Colors.red, size: 18),
              Gap(8),
              Expanded(
                child: Opacity(
                  opacity:
                      message.messageStatus == ForumMessageEntityStatus.sent
                          ? 1
                          : 0.5,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        spacing: 11,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipOval(
                            child: SizedBox.square(
                              dimension: 30,
                              child:
                                  message.authorImage != null
                                      ? CachedNetworkImage(
                                        imageUrl: message.authorImage!,
                                        fit: BoxFit.cover,
                                        placeholder:
                                            (context, url) => Image.asset(
                                              'assets/images/avatar.png',
                                              fit: BoxFit.cover,
                                            ),
                                        errorWidget:
                                            (context, url, error) =>
                                                Image.asset(
                                                  'assets/images/avatar.png',
                                                  fit: BoxFit.cover,
                                                ),
                                      )
                                      : Image.asset(
                                        'assets/images/avatar.png',
                                        fit: BoxFit.cover,
                                      ),
                            ),
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              spacing: 6,
                              children: [
                                Row(
                                  spacing: 9,
                                  children: [
                                    StreamBuilder(
                                      initialData: sl<UserRepository>().user,
                                      stream: sl<UserRepository>().userStream,
                                      builder: (context, asyncSnapshot) {
                                        return Text(
                                          message.authorId ==
                                                  asyncSnapshot.data?.id
                                              ? "You"
                                              : message.authorName,
                                          style: AppText.smallText.copyWith(
                                            color: AppColors.tertiaryColor,
                                          ),
                                        );
                                      },
                                    ),
                                    Text(
                                      DateFormat.jm().format(message.createdAt),
                                      style: AppText.tinyText.copyWith(
                                        color: AppColors.neutrals,
                                      ),
                                    ),
                                  ],
                                ),
                                Text(
                                  message.content,
                                  style: AppText.smallText.copyWith(
                                    color: Color(0xff1e293b),
                                  ),
                                ),
                                if (message.reactionsCount > 0)
                                  InkWell(
                                    onTap: onLike,
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 6,
                                      ),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(8),
                                        color: Color(0xffF7F7F7),
                                        border: Border.all(
                                          color: Color(0xffCDCDCD),
                                        ),
                                      ),
                                      child: Row(
                                        spacing: 4,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            message.isLiked
                                                ? Icons.favorite
                                                : Icons.favorite_border,
                                            color:
                                                message.isLiked
                                                    ? AppColors.error
                                                    : AppColors.neutrals
                                                        .withValues(alpha: .7),
                                            size: 16,
                                          ),
                                          Text(
                                            message.reactionsCount
                                                .formatNumber(),
                                            style: AppText.tinyText,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      if (message.messageStatus ==
                          ForumMessageEntityStatus.failed)
                        Text(
                          "Tap to resend",
                          style: AppText.tinyText.copyWith(
                            color: AppColors.neutrals,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
