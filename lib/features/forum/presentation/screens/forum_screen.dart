import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/forum/presentation/pages/forum_annoucement_page.dart';
import 'package:muta_app/features/forum/presentation/pages/forum_chat_room_page.dart';
import 'package:muta_app/features/forum/presentation/pages/forum_event_page.dart';
import 'package:muta_app/features/forum/presentation/widgets/forum_menu_bottom_sheet.dart';
import 'package:muta_app/features/forum/presentation/widgets/forum_post_widget.dart';
import 'package:muta_app/features/forum/presentation/widgets/forum_tab.dart';
import 'package:muta_app/features/forum/presentation/widgets/forum_tab_controller.dart';
import 'package:muta_app/features/forum/presentation/widgets/forum_tabbar_view.dart';
import 'package:muta_app/features/forum/presentation/widgets/forum_time_header.dart';
import 'package:readmore/readmore.dart';

class ForumScreen extends StatefulWidget {
  static const name = 'forum';
  static const path = '/forum';
  const ForumScreen({super.key});

  @override
  State<ForumScreen> createState() => _ForumScreenState();
}

class _ForumScreenState extends State<ForumScreen> {
  late final ForumTabController forumTabController;

  @override
  void initState() {
    super.initState();
    forumTabController = ForumTabController();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Forum')),
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverToBoxAdapter(
              child: SizedBox(
                height: 160 + 26,
                child: Stack(
                  children: [
                    Positioned(
                      left: 0,
                      right: 0,
                      child: Image.asset(
                        'assets/images/yoga-woman.jpg',
                        fit: BoxFit.cover,
                        height: 160,
                      ),
                    ),
                    Positioned(
                      left: 20,
                      top: 111,
                      child: Container(
                        height: 75,
                        width: 75,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                            image: AssetImage('assets/images/forum-bg.jpg'),
                          ),
                          border: Border.all(width: 2, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverGap(10),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  children: [
                    InkWell(
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          useSafeArea: true,
                          builder: (context) {
                            return ForumMenuBottomSheet();
                          },
                        );
                      },
                      child: Row(
                        children: [
                          Text(
                            'Beginner Strength Club',
                            style: AppText.bodyBase.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Icon(Icons.keyboard_arrow_down),
                          Icon(
                            Icons.verified,
                            color: Color(0xff05B037),
                            size: 16,
                          ),
                        ],
                      ),
                    ),
                    Gap(5),
                    ReadMoreText(
                      'A supportive space for new lifters to build strength and confidence. Share routines, ask questions, and get daily motivation. Weekly challenges + progress shoutout,and get daily motivation. Weekly challenges + progress shoutout,',
                      trimMode: TrimMode.Line,
                      trimLines: 3,
                      delimiter: '...',
                      style: AppText.tinyText.copyWith(
                        color: AppColors.neutrals,
                      ),
                      colorClickableText: AppColors.primaryColor,
                      trimCollapsedText: 'See more',
                      trimExpandedText: 'See less',
                      moreStyle: AppText.tinyText.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryColor,
                      ),
                    ),
                    Gap(9),
                    Row(
                      spacing: 7,
                      children: [
                        SvgPicture.asset(
                          'assets/svgs/people.svg',
                          height: 15,
                          width: 15,
                        ),
                        Expanded(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerLeft,
                            child: Text(
                              '51.6K members • Public Forum ',
                              maxLines: 1,
                              style: AppText.tinyText,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Divider(
                height: 40,
                color: Color(0xffD1D5DB),
                indent: 20,
                endIndent: 20,
              ),
            ),
            SliverOverlapAbsorber(
              sliver: SliverPersistentHeader(
                pinned: true,
                delegate: ForumTabBarPersitentHeaderDelegate(
                  forumTabBar: ForumTabBar(
                    forumTabController: forumTabController,
                    forumTabs: [
                      ForumTab(
                        icon: 'assets/svgs/forum-annoucement.svg',
                        title: 'Annoucements',
                        count: 12,
                      ),
                      ForumTab(
                        icon: 'assets/svgs/forum-feed.svg',
                        title: 'Feeds',
                        count: 1,
                      ),
                      ForumTab(
                        icon: 'assets/svgs/forum-chat.svg',
                        title: 'Chat Room',
                        count: 0,
                      ),
                      ForumTab(
                        icon: 'assets/svgs/forum-event.svg',
                        title: 'Events',
                        count: null,
                      ),
                    ],
                  ),
                ),
              ),
              handle: NestedScrollView.sliverOverlapAbsorberHandleFor(context),
            ),
          ];
        },
        body: ForumTabbarView(
          controller: forumTabController,
          pages: [
            ForumAnnoucementPage(),
            ForumAnnoucementPage(),
            ForumChatRoomPage(),
            ForumEventPage(),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          padding: EdgeInsets.only(left: 20, right: 20, top: 19, bottom: 17),
          child: AppPrimaryButton(
            child: Text("Join Forum", style: AppText.buttonText),
            onTap: () {},
          ),
        ),
      ),
    );
  }
}

class ForumTabBarPersitentHeaderDelegate
    extends SliverPersistentHeaderDelegate {
  final ForumTabBar forumTabBar;
  const ForumTabBarPersitentHeaderDelegate({required this.forumTabBar});

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(vertical: 4),
      child: forumTabBar,
    );
  }

  @override
  double get maxExtent => 34 + 8;

  @override
  double get minExtent => 34 + 8;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return false;
  }
}
