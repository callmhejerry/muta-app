import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';

import '../../domain/entities/chat_entity.dart';

class SenderChatMessageBox extends StatelessWidget {
  final ChatMessageEntity messageEntity;
  const SenderChatMessageBox({super.key, required this.messageEntity});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: messageEntity,

      builder: (context, child) {
        return Align(
          alignment: Alignment.centerRight,
          child: Container(
            constraints: BoxConstraints(
              maxWidth: MediaQuery.sizeOf(context).width * (327 / 390),
            ),
            padding: EdgeInsets.only(top: 8, bottom: 13, left: 13, right: 13),
            decoration: BoxDecoration(
              color: AppColors.primaryColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(8),
                bottomLeft: Radius.circular(8),
              ),
            ),
            child: Column(
              spacing: 6,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  messageEntity.message,
                  style: AppText.smallText.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  mainAxisSize: MainAxisSize.min,
                  spacing: 8,
                  children: [
                    Text(
                      formattedTimestamp(messageEntity.createdAt),
                      style: AppText.tinyText.copyWith(
                        color: Color(0xffB9D8FC),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    switch (messageEntity.messageStatus) {
                      ChatMessageStatus.sent => SvgPicture.asset(
                        'assets/svgs/double-tick.svg',
                      ),
                      ChatMessageStatus.failed => Icon(
                        Icons.error_outline,
                        color: Colors.red,
                        size: 16,
                      ),
                      ChatMessageStatus.sending => Icon(
                        Icons.access_time,
                        size: 16,
                      ),
                    },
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

String formattedTimestamp(DateTime dateTime) {
  final timePart = DateFormat('h:mm a').format(dateTime); // e.g. 2:30 PM
  final monthPart = DateFormat('MMM').format(dateTime); // e.g. Jan
  final day = dateTime.day;
  final suffix = _ordinalSuffix(day);
  return '$timePart, $monthPart $day$suffix'; // 2:30 PM, Jan 16th
}

String _ordinalSuffix(int day) {
  if (day >= 11 && day <= 13) return 'th';
  switch (day % 10) {
    case 1:
      return 'st';
    case 2:
      return 'nd';
    case 3:
      return 'rd';
    default:
      return 'th';
  }
}
