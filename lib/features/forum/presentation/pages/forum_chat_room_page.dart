import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/forum/presentation/widgets/forum_time_header.dart';

class ForumChatRoomPage extends StatelessWidget {
  const ForumChatRoomPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      key: PageStorageKey<String>('Chats Room'),
      slivers: [
        SliverGap(17),
        SliverOverlapInjector(
          handle: NestedScrollView.sliverOverlapAbsorberHandleFor(context),
        ),
        SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          sliver: SliverList.separated(
            itemBuilder: (context, index) {
              if (index % 5 == 0) {
                return ForumTimeHeader();
              }
              return Row(
                spacing: 11,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipOval(
                    child: SizedBox.square(
                      dimension: 30,
                      child: Image.asset(
                        'assets/images/dead-lift.jpg',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Column(
                      spacing: 8,
                      children: [
                        Row(
                          spacing: 9,
                          children: [
                            Text(
                              'Jerry',
                              style: AppText.smallText.copyWith(
                                color: AppColors.tertiaryColor,
                              ),
                            ),
                            Text(
                              DateFormat.jm().format(DateTime.now()),
                              style: AppText.tinyText.copyWith(
                                color: AppColors.neutrals,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          'Just started my weight loss plan today! 💪🏽',
                          style: AppText.smallText.copyWith(
                            color: Color(0xff1e293b),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
            separatorBuilder: (context, index) => Gap(24),
            itemCount: 10,
          ),
        ),
      ],
    );
  }
}
