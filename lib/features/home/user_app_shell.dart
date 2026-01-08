import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/features/calls/data/service/call_notification_service.dart';
import 'package:muta_app/features/chat_sync/bloc/private_chat_sync_bloc/private_chat_sync_bloc.dart';
import 'package:muta_app/features/chat_sync/bloc/private_chat_sync_bloc/private_chat_sync_bloc_event.dart';
import 'package:muta_app/features/home/blocs/user_bottom_navigation_bloc/user_bottom_navigation_bloc.dart';
import 'package:muta_app/features/notification/bloc/notification_bloc.dart';
import 'package:muta_app/features/shared/service/notification_service.dart';

import '../chat_sync/bloc/forum_sync_bloc/forum_sync_bloc.dart'
    show ForumSyncBloc;
import '../chat_sync/bloc/forum_sync_bloc/forum_sync_bloc_event.dart';
import '../subscription/bloc/manage_subcription_bloc/manage_subcription_bloc.dart'
    show ManageSubcriptionBloc;
import '../user_profile/bloc/notification_reminder_bloc/notification_reminder_bloc.dart';

class UserAppShell extends StatefulWidget {
  final Widget child;

  const UserAppShell({super.key, required this.child});

  @override
  State<UserAppShell> createState() => _UserAppShellState();
}

class _UserAppShellState extends State<UserAppShell> {
  late UserBottomNavigationBloc userBottomNavigationBloc;

  @override
  void initState() {
    super.initState();
    CallNotificationService.handleCallOpenApp();

    userBottomNavigationBloc = context.read<UserBottomNavigationBloc>();
    context.read<NotificationBloc>().getUnreadNotification();
    context.read<ManageSubcriptionBloc>().getSubscriptionStatus();
    context.read<ForumSyncBloc>().add(ForumSyncBlocEventSyncForumChat());
    context.read<PrivateChatSyncBloc>().add(
      PrivateChatSyncBlocEventSyncPrivateChat(),
    );
    context.read<NotificationReminderBloc>().setInitialNotification();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      NotificationService.onAppOpen();
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) {
          return;
        }
        if (userBottomNavigationBloc.state != 0) {
          userBottomNavigationBloc.onTap(context: context, index: 0);
        } else {
          await SystemNavigator.pop();
        }
      },
      child: Scaffold(
        body: widget.child,
        bottomNavigationBar: BlocBuilder<UserBottomNavigationBloc, int>(
          builder: (context, state) {
            return BottomNavigationBar(
              currentIndex: state,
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
              onTap: (index) {
                userBottomNavigationBloc.onTap(context: context, index: index);
              },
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
                  activeIcon: SvgPicture.asset(
                    'assets/svgs/analysis-active.svg',
                  ),
                  label: 'Analysis',
                ),
                BottomNavigationBarItem(
                  icon: SvgPicture.asset('assets/svgs/gift-inactive.svg'),
                  activeIcon: SvgPicture.asset('assets/svgs/gift-active.svg'),
                  label: 'Gift User',
                ),
                // BottomNavigationBarItem(
                //   activeIcon: StreamBuilder(
                //     initialData: sl<UserRepository>().user,
                //     stream: sl<UserRepository>().userStream,
                //     builder: (context, snapshot) {
                //       final image = snapshot.data?.image?.imageUrl;

                //       if (image == null) {
                //         return SvgPicture.asset(
                //           'assets/svgs/profile-inactive.svg',
                //         );
                //       }
                //       return Container(
                //         height: 22,
                //         width: 22,
                //         clipBehavior: Clip.antiAlias,
                //         decoration: BoxDecoration(
                //           border: Border.all(color: AppColors.primaryColor),
                //           shape: BoxShape.circle,
                //           image: DecorationImage(
                //             image: CachedNetworkImageProvider(image),
                //           ),
                //         ),
                //       );
                //     },
                //   ),
                //   icon: StreamBuilder(
                //     initialData: sl<UserRepository>().user,
                //     stream: sl<UserRepository>().userStream,
                //     builder: (context, snapshot) {
                //       final image = snapshot.data?.image?.imageUrl;

                //       return Container(
                //         height: 22,
                //         width: 22,
                //         clipBehavior: Clip.antiAlias,
                //         decoration: BoxDecoration(
                //           border: Border.all(color: Color(0xff777777)),
                //           shape: BoxShape.circle,
                //         ),
                //         child:
                //             image == null
                //                 ? SvgPicture.asset(
                //                   'assets/svgs/profile-inactive.svg',
                //                   fit: BoxFit.cover,
                //                 )
                //                 : CachedNetworkImage(
                //                   imageUrl: image,
                //                   fit: BoxFit.cover,
                //                 ),
                //       );
                //     },
                //   ),
                //   label: 'Profile',
                // ),
              ],
            );
          },
        ),
      ),
    );
  }
}
