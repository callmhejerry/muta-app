import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/features/calls/data/service/call_notification_service.dart';
import 'package:muta_app/features/chat_sync/bloc/forum_sync_bloc/forum_sync_bloc.dart';
import 'package:muta_app/features/chat_sync/bloc/forum_sync_bloc/forum_sync_bloc_state.dart';
import 'package:muta_app/features/chat_sync/bloc/private_chat_sync_bloc/private_chat_sync_bloc.dart';
import 'package:muta_app/user_app/features/home/blocs/coach_bottom_navigation_bloc/coach_navigation_bloc.dart';
import 'package:muta_app/features/subscription/bloc/manage_subcription_bloc/manage_subcription_bloc.dart';
import 'package:muta_app/user_app/features/user_profile/bloc/notification_reminder_bloc/notification_reminder_bloc.dart';
import 'package:muta_app/user_app/features/user_profile/domain/repositories/user_repository.dart';
import 'package:muta_app/locator.dart';

import '../../../features/chat_sync/bloc/private_chat_sync_bloc/private_chat_sync_bloc_state.dart';
import '../../../features/shared/service/notification_service.dart';

class CoachAppShell extends StatefulWidget {
  final Widget child;
  const CoachAppShell({super.key, required this.child});

  @override
  State<CoachAppShell> createState() => _CoachAppShellState();
}

class _CoachAppShellState extends State<CoachAppShell> {
  late CoachNavigationBloc coachNavigationBloc;

  @override
  void initState() {
    super.initState();
    // Initialize the current index based on the initial route
    CallNotificationService.handleCallOpenApp();
    NotificationService.onAppOpen();
    coachNavigationBloc = context.read<CoachNavigationBloc>();
    context.read<ManageSubcriptionBloc>().getSubscriptionStatus();
    context.read<NotificationReminderBloc>().setInitialNotification();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) {
          return;
        }
        if (coachNavigationBloc.state != 0) {
          coachNavigationBloc.onTap(context: context, index: 0);
        } else {
          await SystemNavigator.pop();
        }
      },
      child: Scaffold(
        body: widget.child,
        bottomNavigationBar: BlocBuilder<CoachNavigationBloc, int>(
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
                coachNavigationBloc.onTap(context: context, index: index);
              },
              items: [
                BottomNavigationBarItem(
                  icon: SvgPicture.asset('assets/svgs/overview-inactive.svg'),
                  activeIcon: SvgPicture.asset(
                    'assets/svgs/overview-active.svg',
                  ),
                  label: 'Overview',
                ),
                BottomNavigationBarItem(
                  icon:
                      BlocSelector<
                        PrivateChatSyncBloc,
                        PrivateChatSyncBlocState,
                        int
                      >(
                        selector: (state) {
                          return state.totalUnreadMessage;
                        },
                        builder: (context, state) {
                          return Badge.count(
                            count: state,
                            isLabelVisible: state > 0,
                            child: SvgPicture.asset(
                              'assets/svgs/chat-inactive.svg',
                            ),
                          );
                        },
                      ),
                  activeIcon:
                      BlocSelector<
                        PrivateChatSyncBloc,
                        PrivateChatSyncBlocState,
                        int
                      >(
                        selector: (state) {
                          return state.totalUnreadMessage;
                        },
                        builder: (context, state) {
                          return Badge.count(
                            count: state,
                            isLabelVisible: state > 0,
                            child: SvgPicture.asset(
                              'assets/svgs/chat-active.svg',
                            ),
                          );
                        },
                      ),
                  label: 'Chats',
                ),
                BottomNavigationBarItem(
                  icon: SvgPicture.asset(
                    'assets/svgs/call.svg',
                    colorFilter: .mode(Color(0xff777777), .srcIn),
                  ),
                  activeIcon: SvgPicture.asset(
                    'assets/svgs/call-filled.svg',
                    fit: .scaleDown,
                    height: 22,
                    colorFilter: .mode(AppColors.primaryColor, .srcIn),
                  ),
                  label: 'Calls',
                ),
                BottomNavigationBarItem(
                  icon: BlocBuilder<ForumSyncBloc, ForumSyncBlocState>(
                    builder: (context, state) {
                      return Badge.count(
                        offset: Offset(20, 9),
                        alignment: Alignment.topLeft,
                        smallSize: 15,
                        largeSize: 15,
                        textStyle: TextStyle(fontSize: 9),
                        count: state.unreadMessageCount,
                        isLabelVisible: state.unreadMessageCount > 0,
                        child: SvgPicture.asset(
                          'assets/svgs/Forum-inactive.svg',
                        ),
                      );
                    },
                  ),
                  activeIcon: BlocBuilder<ForumSyncBloc, ForumSyncBlocState>(
                    builder: (context, state) {
                      return Badge.count(
                        offset: Offset(20, 9),
                        alignment: Alignment.topLeft,
                        smallSize: 15,
                        largeSize: 15,
                        count: state.unreadMessageCount,
                        isLabelVisible: state.unreadMessageCount > 0,
                        child: SvgPicture.asset('assets/svgs/Forum-active.svg'),
                      );
                    },
                  ),
                  label: 'Forum',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.shopping_cart_outlined),
                  label: 'Store',
                ),
                BottomNavigationBarItem(
                  activeIcon: StreamBuilder(
                    initialData: sl<IUserRepository>().user,
                    stream: sl<IUserRepository>().userStream,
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
                    initialData: sl<IUserRepository>().user,
                    stream: sl<IUserRepository>().userStream,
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
                        child: image == null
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
      ),
    );
  }
}
