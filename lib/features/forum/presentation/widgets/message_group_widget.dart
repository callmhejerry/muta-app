import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/forum/entity/forum_message_entity.dart';
import 'package:muta_app/features/forum/entity/grouped_messages.dart';
import 'package:muta_app/features/forum/presentation/widgets/forum_time_header.dart';

class MessageGroup extends StatelessWidget {
  final GroupedMessages groupedMessages;
  final Function(String) onLike;

  const MessageGroup({
    super.key,
    required this.groupedMessages,
    required this.onLike,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Date header
        ForumTimeHeader(date: _formatDate(groupedMessages.date)),
        // Messages
        ...groupedMessages.messages.reversed.map(
          (message) => Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: ForumMessageWidget(
              message: message,
              onLike: () => onLike(message.id),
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
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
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
    return Row(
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
                          (context, url, error) => Image.asset(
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
            spacing: 8,
            children: [
              Row(
                spacing: 9,
                children: [
                  Text(
                    message.authorName,
                    style: AppText.smallText.copyWith(
                      color: AppColors.tertiaryColor,
                    ),
                  ),
                  Text(
                    DateFormat.jm().format(message.createdAt),
                    style: AppText.tinyText.copyWith(color: AppColors.neutrals),
                  ),
                ],
              ),
              Text(
                message.content,
                style: AppText.smallText.copyWith(color: Color(0xff1e293b)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
