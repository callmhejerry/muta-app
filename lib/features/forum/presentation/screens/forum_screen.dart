import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/features/coach/presentation/screens/coach_explore_screen.dart';
import 'package:muta_app/features/forum/presentation/pages/forum_chat_room_page.dart';
import 'package:muta_app/features/forum/presentation/widgets/forum_tab.dart';

class ForumScreen extends StatefulWidget {
  static const coachName = 'coach-forum';
  static const coachPath = '/coach-forum';
  static const name = 'forum';
  static const path = '/forum';
  const ForumScreen({super.key});

  @override
  State<ForumScreen> createState() => _ForumScreenState();
}

class _ForumScreenState extends State<ForumScreen> {
  late final FocusNode messageFocusNode;
  late final TextEditingController messageController;

  @override
  void initState() {
    super.initState();
    messageController = TextEditingController();
    messageFocusNode = FocusNode();
    messageFocusNode.addListener(() {
      debugPrint("MessageBox has focus ${messageFocusNode.hasPrimaryFocus}");
    });
  }

  @override
  void dispose() {
    messageFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: ListenableBuilder(
        listenable: messageFocusNode,
        builder: (context, child) {
          if (messageFocusNode.hasFocus) {
            return child!;
          }
          return SizedBox.shrink();
        },
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 19, horizontal: 20),
          child: Row(
            spacing: 10,
            children: [
              Expanded(
                child: TextField(
                  style: TextStyle(
                    color: AppColors.brandBlack,
                    fontWeight: FontWeight.w500,
                  ),
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 11,
                      horizontal: 12,
                    ),
                    hintText: 'Write a message...',
                    hintStyle: TextStyle(
                      color: Color(0xffC7C7C7),
                      fontWeight: FontWeight.w500,
                    ),
                    fillColor: Color(0xffF2F7FE),
                    filled: true,
                    constraints: BoxConstraints(maxHeight: 41),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                      borderSide: BorderSide(
                        color: Color(0xffC7C7C7),
                        width: .8,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                      borderSide: BorderSide(
                        color: Color(0xffC7C7C7),
                        width: .8,
                      ),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                      borderSide: BorderSide(
                        color: Color(0xffC7C7C7),
                        width: .8,
                      ),
                    ),
                  ),
                  focusNode: messageFocusNode,
                  onTapOutside: (_) {
                    FocusManager.instance.primaryFocus?.unfocus();
                  },
                ),
              ),
              Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primaryColor,
                ),
                child: Center(child: SvgPicture.asset('assets/svgs/send.svg')),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: ListenableBuilder(
        listenable: messageFocusNode,
        builder: (context, _) {
          if (messageFocusNode.hasPrimaryFocus) {
            return SizedBox.shrink();
          }
          return FloatingActionButton(
            shape: CircleBorder(),
            backgroundColor: AppColors.primaryColor,
            onPressed: () {
              if (!messageFocusNode.hasFocus) {
                FocusManager.instance.primaryFocus?.requestFocus(
                  messageFocusNode,
                );
              }
            },
            child: Icon(Icons.keyboard_outlined, color: Color(0xffD0E5FD)),
          );
        },
      ),
      appBar: AppBar(
        title: Text('Forum'),
        actions: [
          // TODO: ONLY SHOW THIS FOR PREMUIM USERS
          InkWell(
            onTap: () {
              context.pushNamed(CoachExploreScreen.name);
            },
            child: SvgPicture.asset('assets/svgs/people-group.svg'),
          ),
          Gap(20),
          SvgPicture.asset('assets/svgs/search.svg'),
          Gap(20),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: SizedBox(
              height: 69 + 27,
              child: Stack(
                children: [
                  Positioned(
                    left: 0,
                    right: 0,
                    height: 69,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(
                          'assets/images/store-image.jpg',
                          fit: BoxFit.cover,
                        ),
                        ColoredBox(
                          color: Color(0xff00397b).withValues(alpha: .5),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    top: 21,
                    child: Container(
                      height: 75,
                      width: 75,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          image: AssetImage('assets/images/muta-bg.png'),
                        ),
                        border: Border.all(width: 2, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverPadding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
            sliver: ForumChatRoomPage(),
          ),
        ],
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
