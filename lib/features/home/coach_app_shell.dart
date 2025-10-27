import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/features/calls/data/service/call_notification_service.dart';
import 'package:muta_app/features/chats/presentation/screens/chat_list_screen.dart';
import 'package:muta_app/features/forum/presentation/screens/forum_screen.dart';
import 'package:muta_app/features/home/presentation/screens/coach_overview_screen.dart';
import 'package:muta_app/features/user_profile/model/repository/user_repository.dart';
import 'package:muta_app/features/user_profile/presentation/screens/coach_profile_screen.dart';
import 'package:muta_app/locator.dart';

class CoachAppShell extends StatefulWidget {
  final Widget child;
  const CoachAppShell({super.key, required this.child});

  @override
  State<CoachAppShell> createState() => _CoachAppShellState();
}

class _CoachAppShellState extends State<CoachAppShell> {
  int currentIndex = 0;

  void _onTap(int index) {
    switch (index) {
      case 0:
        context.goNamed(CoachOverviewScreen.name);
        break;
      case 1:
        context.goNamed(ChatListScreen.coachName);
        break;
      case 2:
        context.goNamed(ForumScreen.coachName);
        break;
      case 3:
        context.goNamed(CoachUserProfileScreen.name);
        break;
      default:
    }

    setState(() {
      currentIndex = index;
    });
  }

  @override
  void initState() {
    super.initState();
    // Initialize the current index based on the initial route
    CallNotificationService.handleCallOpenApp();
    final initialRoute = GoRouter.of(context).state.matchedLocation;

    if (initialRoute.contains(CoachOverviewScreen.path)) {
      currentIndex = 0;
    } else if (initialRoute.contains(ChatListScreen.coachPath)) {
      currentIndex = 1;
    } else if (initialRoute.contains(ForumScreen.coachPath)) {
      currentIndex = 2;
    } else if (initialRoute.contains(CoachUserProfileScreen.path)) {
      currentIndex = 3;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.child,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        unselectedItemColor: Color(0xff777777),
        unselectedLabelStyle: TextStyle(
          fontSize: 9,
          color: Color(0xff777777),
          fontWeight: FontWeight.w600,
        ),
        selectedLabelStyle: const TextStyle(
          fontSize: 9,
          fontWeight: FontWeight.w600,
        ),
        selectedItemColor: AppColors.primaryColor,
        onTap: _onTap,
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset('assets/svgs/overview-inactive.svg'),
            activeIcon: SvgPicture.asset('assets/svgs/overview-active.svg'),
            label: 'Overview',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset('assets/svgs/chat-inactive.svg'),
            activeIcon: SvgPicture.asset('assets/svgs/chat-active.svg'),
            label: 'Chats',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset('assets/svgs/Forum-inactive.svg'),
            activeIcon: SvgPicture.asset('assets/svgs/Forum-active.svg'),
            label: 'Forum',
          ),
          BottomNavigationBarItem(
            activeIcon: StreamBuilder(
              initialData: sl<UserRepository>().user,
              stream: sl<UserRepository>().userStream,
              builder: (context, snapshot) {
                final image = snapshot.data?.image?.imageUrl;

                if (image == null) {
                  return SvgPicture.asset('assets/svgs/profile-inactive.svg');
                }
                return Container(
                  height: 22,
                  width: 22,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.primaryColor),
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      image: CachedNetworkImageProvider(image),
                    ),
                  ),
                );
              },
            ),
            icon: StreamBuilder(
              initialData: sl<UserRepository>().user,
              stream: sl<UserRepository>().userStream,
              builder: (context, snapshot) {
                final image = snapshot.data?.image?.imageUrl;

                return Container(
                  height: 22,
                  width: 22,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    border: Border.all(color: Color(0xff777777)),
                    shape: BoxShape.circle,
                  ),
                  child:
                      image == null
                          ? SvgPicture.asset(
                            'assets/svgs/profile-inactive.svg',
                            fit: BoxFit.cover,
                          )
                          : CachedNetworkImage(
                            imageUrl: image,
                            fit: BoxFit.cover,
                          ),
                );
              },
            ),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
