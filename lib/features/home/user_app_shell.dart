import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/features/user_profile/model/repository/user_repository.dart';
import 'package:muta_app/locator.dart';

class UserAppShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const UserAppShell({super.key, required this.navigationShell});

  void _onTap(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: navigationShell.currentIndex,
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
