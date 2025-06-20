import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/search_input_decoration.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/widgets/custom_popup_menu.dart';
import 'package:muta_app/features/chats/presentation/screens/chat_list_screen.dart';
import 'package:muta_app/features/coach/presentation/widgets/coach_fliter_popup_menu.dart';

class CoachExploreScreen extends StatelessWidget {
  static const name = 'coach-explore';
  static const path = '/coach-explore';
  const CoachExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: Icon(Icons.arrow_back),
        ),
        title: Text('Coaches'),
        actions: [
          InkWell(
            onTap: () {
              context.pushNamed(ChatListScreen.name);
            },
            child: Padding(
              padding: EdgeInsets.all(4),
              child: SvgPicture.asset('assets/svgs/chats.svg'),
            ),
          ),
          Gap(20),
          CustomPopupMenu(
            relativePosition: Offset(-150, 35), // Fixed position
            width: 176,
            height: 275,
            backgroundColor: Colors.white,
            borderRadius: 7,
            border: Border.all(color: Color(0xffD1D5DB)),
            boxShadow: [
              BoxShadow(
                offset: Offset(0, 4),
                color: Colors.black.withValues(alpha: .16),
                blurRadius: 4,
              ),
            ],
            content: CoachFilterPopupMenu(),
            child: Padding(
              padding: const EdgeInsets.all(4.0),
              child: SvgPicture.asset('assets/svgs/filter.svg'),
            ),
          ),
          Gap(20),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                decoration: searchInputDecoration(
                  hintText: 'Search coaches by name or niche',
                ),
              ),
              Gap(25),
              Row(
                children: [
                  Text(
                    'Top Coaches',
                    style: AppText.smallText.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Icon(Icons.keyboard_arrow_down_outlined, size: 20),
                ],
              ),
              Gap(12),
              Expanded(
                child: CustomScrollView(
                  slivers: [
                    SliverGrid.builder(
                      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                        maxCrossAxisExtent: 169,
                        crossAxisSpacing: 11,
                        mainAxisExtent: 210,
                        mainAxisSpacing: 12,
                      ),
                      itemCount: 6,
                      itemBuilder: (context, index) {
                        return Container(
                          clipBehavior: Clip.antiAlias,
                          decoration: BoxDecoration(
                            color: Color(0xffF8F8F8),
                            boxShadow: [
                              BoxShadow(
                                color: Color(0xffE7E7E7).withValues(alpha: .25),
                                offset: Offset(0, 3.7),
                                blurRadius: 9,
                              ),
                            ],
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Column(
                            children: [
                              Image.asset(
                                'assets/images/coach.png',
                                fit: BoxFit.cover,
                                height: 120,
                                width: double.infinity,
                              ),
                              Padding(
                                padding: EdgeInsets.all(10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      spacing: 2,
                                      children: [
                                        Flexible(
                                          child: Text(
                                            'Coach Name',
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: AppText.smallText.copyWith(
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                        Icon(
                                          Icons.verified,
                                          size: 16,
                                          color: AppColors.secondaryColor,
                                        ),
                                      ],
                                    ),
                                    Text(
                                      'Weight Loss, Weight Gain, +2',
                                      style: TextStyle(
                                        fontSize: 10,
                                        color: Color(0xff808080),
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Divider(
                                thickness: 1,
                                color: Color(0xffC7C7C7),
                                height: 0,
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.star,
                                      size: 16,
                                      color: Color(0xffFBBF24),
                                    ),
                                    Gap(4),
                                    Text(
                                      '4.5',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xff8F8F8F),
                                      ),
                                    ),
                                    Spacer(),
                                    Text(
                                      'Online',
                                      style: TextStyle(
                                        color: Color(0xff00C49A),
                                        fontSize: 10,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    Gap(4),
                                    Container(
                                      height: 7,
                                      width: 7,
                                      decoration: BoxDecoration(
                                        color: Color(0xff00C49A),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                    SliverGap(30),
                    SliverToBoxAdapter(
                      child: Center(
                        child: AppSecondaryButton(
                          height: 41,
                          width: 102,
                          onTap: () {},
                          child: Text(
                            'Load more',
                            style: TextStyle(
                              fontSize: 14,
                              color: AppColors.primaryColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SliverGap(20),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
