import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/shared_features/forum/presentation/widgets/forum_time_header.dart';

class ForumEventPage extends StatelessWidget {
  const ForumEventPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      key: PageStorageKey<String>('Events'),
      slivers: [
        SliverGap(17),
        SliverOverlapInjector(
          handle: NestedScrollView.sliverOverlapAbsorberHandleFor(context),
        ),
        SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          sliver: SliverList.separated(
            itemBuilder: (context, index) {
              if (index % 2 == 0) {
                return ForumTimeHeader(
                  isNew: false,
                  date: DateFormat('MMMM d, yyyy').format(DateTime.now()),
                );
              }
              return SizedBox(
                height: 108,
                child: Row(
                  spacing: 17,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(7),
                      child: SizedBox(
                        height: 108,
                        width: 119,
                        child: Image.asset(
                          'assets/images/dead-lift.jpg',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Sat, May 27, 2025 | 10:00 AM',
                            style: AppText.tinyText.copyWith(
                              color: AppColors.neutrals,
                            ),
                          ),

                          Text(
                            'The Go-Woman Feat',
                            style: AppText.smallText.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Spacer(),
                          Text(
                            'Aso Villa, Phase 2, Asokoro, Abuja',
                            style: AppText.tinyText.copyWith(
                              color: Color(0xff1E293B),
                            ),
                          ),

                          Text(
                            'Get Directions',
                            style: AppText.tinyText.copyWith(
                              fontSize: 13,
                              color: AppColors.primaryColor,
                              decoration: TextDecoration.underline,
                              decorationColor: AppColors.primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
            separatorBuilder: (context, index) => Gap(10),
            itemCount: 10,
          ),
        ),
      ],
    );
  }
}
