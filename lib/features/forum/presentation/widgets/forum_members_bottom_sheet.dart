import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';

class ForumMembersBottomSheet extends StatefulWidget {
  const ForumMembersBottomSheet({super.key});

  @override
  State<ForumMembersBottomSheet> createState() =>
      _ForumMembersBottomSheetState();
}

class _ForumMembersBottomSheetState extends State<ForumMembersBottomSheet>
    with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return BottomSheet(
      onClosing: () {},
      backgroundColor: Colors.white,
      animationController: BottomSheet.createAnimationController(this),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(45),
          topRight: Radius.circular(45),
        ),
      ),
      builder: (context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 17.0,
                horizontal: 30,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      context.pop();
                    },
                    child: Icon(Icons.arrow_back, color: Colors.black),
                  ),
                  Text('Forum Members (34.4k)', style: AppText.bodyLarge),
                  InkWell(
                    onTap: () {
                      context.pop();
                    },
                    child: Icon(Icons.close, color: Colors.black),
                  ),
                ],
              ),
            ),
            Divider(color: Color(0xffD1D5DB), height: 0),
            Gap(22),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 26),
                child: CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: Text(
                        'Admins (5)',
                        style: AppText.smallText.copyWith(
                          color: AppColors.neutrals,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    SliverGap(16),
                    SliverList.separated(
                      itemCount: 5,
                      itemBuilder: (context, index) {
                        return ForumMemberCard();
                      },
                      separatorBuilder: (context, index) => Gap(12),
                    ),
                    SliverGap(24),
                    SliverToBoxAdapter(
                      child: Text(
                        'Members (34.5k)',
                        style: AppText.smallText.copyWith(
                          color: AppColors.neutrals,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    SliverGap(16),
                    SliverList.separated(
                      itemCount: 20,
                      itemBuilder: (context, index) {
                        return ForumMemberCard();
                      },
                      separatorBuilder: (context, index) => Gap(12),
                    ),
                    SliverGap(16),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class ForumMemberCard extends StatelessWidget {
  const ForumMemberCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 30 / 2,
          backgroundColor: AppColors.primaryColor,
          backgroundImage: Image.asset('assets/images/dead-lift.jpg').image,
        ),
        Gap(12),
        Expanded(
          child: Row(
            spacing: 3,
            children: [
              Flexible(
                child: Text(
                  'Joel',
                  style: AppText.smallText.copyWith(
                    color: AppColors.tertiaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Icon(Icons.verified, color: AppColors.tertiaryColor, size: 13),
            ],
          ),
        ),
        Gap(12),
        Text(
          'Joined Jan 2, 2025',
          style: AppText.tinyText.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.neutrals,
          ),
        ),
      ],
    );
  }
}
