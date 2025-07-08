import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/features/analysis/presentation/screens/analysis_screen.dart';
import 'package:muta_app/features/diet/presentation/screens/diet_screen.dart';
import 'package:muta_app/features/forum/presentation/screens/forum_screen.dart';
import 'package:muta_app/features/home/presentation/screens/home_screen.dart';
import 'package:muta_app/features/user_profile/model/repository/user_repository.dart';
import 'package:muta_app/features/user_profile/presentation/screens/user_profile_screen.dart';
import 'package:muta_app/features/workout_plans/presentation/screen/workout_plans_screen.dart';
import 'package:muta_app/locator.dart';

class UserAppShell extends StatefulWidget {
  final Widget child;

  const UserAppShell({super.key, required this.child});

  @override
  State<UserAppShell> createState() => _UserAppShellState();
}

class _UserAppShellState extends State<UserAppShell> {
  ValueNotifier<int> currentIndex = ValueNotifier(0);

  void _onTap(int index) {
    switch (index) {
      case 0:
        context.goNamed(HomeScreen.name);
        break;
      case 1:
        context.goNamed(DietScreen.name);
        break;
      case 2:
        context.goNamed(WorkoutPlansScreen.name);
        break;
      case 3:
        context.goNamed(ForumScreen.name);
        break;
      case 4:
        context.goNamed(AnalysisScreen.name);
        break;
      case 5:
        context.goNamed(UserProfileScreen.name);
        break;
      default:
    }
    currentIndex.value = index;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.child,
      bottomNavigationBar: ValueListenableBuilder(
        valueListenable: currentIndex,
        builder: (context, value, child) {
          return BottomNavigationBar(
            currentIndex: value,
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
                icon: SvgPicture.asset('assets/svgs/home-inactive.svg'),
                activeIcon: SvgPicture.asset('assets/svgs/home-active.svg'),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: SvgPicture.asset('assets/svgs/diet-inactive.svg'),
                activeIcon: SvgPicture.asset('assets/svgs/diet-active.svg'),
                label: 'Diet',
              ),
              BottomNavigationBarItem(
                icon: SvgPicture.asset('assets/svgs/plans-inactive.svg'),
                activeIcon: SvgPicture.asset('assets/svgs/plans-active.svg'),
                label: 'Plans',
              ),
              BottomNavigationBarItem(
                icon: SvgPicture.asset('assets/svgs/Forum-inactive.svg'),
                activeIcon: SvgPicture.asset('assets/svgs/Forum-active.svg'),
                label: 'Forum',
              ),
              BottomNavigationBarItem(
                icon: SvgPicture.asset('assets/svgs/analysis-inactive.svg'),
                activeIcon: SvgPicture.asset('assets/svgs/analysis-active.svg'),
                label: 'Analysis',
              ),
              BottomNavigationBarItem(
                activeIcon: StreamBuilder(
                  initialData: sl<UserRepository>().user,
                  stream: sl<UserRepository>().userStream,
                  builder: (context, snapshot) {
                    final image = snapshot.data?.image?.imageUrl;

                    if (image == null) {
                      return SvgPicture.asset(
                        'assets/svgs/profile-inactive.svg',
                      );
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
          );
        },
      ),
    );
  }
}
