import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/custom_popup_menu.dart';
import 'package:muta_app/features/notification/bloc/notification_bloc.dart';
import 'package:muta_app/features/notification/bloc/notification_bloc_state.dart';
import 'package:muta_app/features/notification/domain/entities/notification_entity.dart';
import 'package:muta_app/features/notification/presentation/widgets/notification_card.dart';

class NotificationScreen extends StatefulWidget {
  static const name = 'notification_screen';
  static const path = '/notification';
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  late final NotificationBloc notificationBloc;
  late final CustomPopupMenuController notificationPopupController;

  @override
  void initState() {
    super.initState();
    notificationBloc = context.read<NotificationBloc>();
    notificationBloc.getNotifications();
    notificationPopupController = CustomPopupMenuController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        automaticallyImplyLeading: true,
        elevation: 1,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            context.pop();
          },
        ),
        actions: [
          BlocBuilder<NotificationBloc, NotificationBlocState>(
            builder: (context, state) {
              if (state.notifications?.isNotEmpty == true) {
                return Row(
                  children: [
                    CustomPopupMenu(
                      popupMenuController: notificationPopupController,
                      relativePosition: Offset(-170, 40), // Fixed position
                      width: 192,
                      height: state.inSelectMode ? 104 : 139,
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
                      content:
                          state.inSelectMode
                              ? SelectedNotificationPopupMenu(
                                deleteSelected: () {
                                  notificationBloc
                                      .deleteSelectedNotifications();
                                  notificationPopupController.removeOverlay();
                                },
                                markSelectedAsRead: () {
                                  notificationBloc
                                      .markSelectedNotificationsAsRead();
                                  notificationPopupController.removeOverlay();
                                },
                              )
                              : NotificationPopupMenu(
                                deleteNotification: () {
                                  notificationBloc.deleteAllNotification();
                                  notificationPopupController.removeOverlay();
                                },
                                markAsRead: () {
                                  notificationBloc.markAllNotificationsAsRead();
                                },

                                selectItem: () {
                                  notificationBloc.enterSelectMode();
                                  notificationPopupController.removeOverlay();
                                },
                              ),
                      child: Icon(Icons.more_horiz),
                    ),
                    if (state.inSelectMode)
                      IconButton(
                        onPressed: () {
                          notificationBloc.exitFromSelectMode();
                        },
                        icon: Icon(Icons.close),
                      ),
                  ],
                );
              }

              return SizedBox();
            },
          ),
          Gap(16),
        ],
      ),
      body: BlocBuilder<NotificationBloc, NotificationBlocState>(
        builder: (context, state) {
          switch (state.stateStatus) {
            case StateStatus.loading:
              return Center(
                child: SpinKitFadingCircle(
                  color: AppColors.primaryColor,
                  size: 24,
                ),
              );
            case StateStatus.empty:
              return Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset('assets/svgs/no-notification.svg'),
                      Text("You don't have any notifications"),
                    ],
                  ),
                ),
              );
            case StateStatus.success:
              if (state.notifications != null &&
                  state.notifications!.isNotEmpty) {
                final notifications = state.notifications;
                return ListView.separated(
                  itemBuilder: (context, index) {
                    return NotificationCard(
                      inSelectMode: state.inSelectMode,
                      isSelected: state.selectedItems.contains(
                        notifications[index],
                      ),

                      onTap: () {
                        final notification = notifications[index];
                        if (state.inSelectMode) {
                          notificationBloc.toggleSelectNotification(
                            notification: notification,
                          );
                        } else {
                          notificationBloc.markSingleNotificationAsRead(
                            notification: notification,
                          );
                          showNotificationDialog(
                            notification: notification,
                            context: context,
                          );
                        }
                      },
                      notificationEntity: notifications[index],
                    );
                  },
                  separatorBuilder: (context, index) => Gap(1),
                  itemCount: notifications!.length,
                );
              } else {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset('assets/svgs/no-notification.svg'),
                        Text("You don't have any notifications"),
                      ],
                    ),
                  ),
                );
              }
            case StateStatus.error:
              return Center(
                child: Padding(
                  padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
                  child: Column(
                    spacing: 10,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        state.errorMessage ?? "Opps, something went wrong",
                        textAlign: TextAlign.center,
                      ),
                      FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.primaryColor,
                        ),
                        onPressed: () => notificationBloc.getNotifications(),
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                ),
              );
            default:
              return SizedBox.shrink();
          }
        },
      ),
    );
  }
}

class NotificationPopupMenu extends StatelessWidget {
  final VoidCallback markAsRead;
  final VoidCallback deleteNotification;
  final VoidCallback selectItem;
  const NotificationPopupMenu({
    super.key,
    required this.deleteNotification,
    required this.markAsRead,
    required this.selectItem,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          InkWell(
            onTap: markAsRead,
            child: Text(
              "Mark all as read",
              style: AppText.smallText.copyWith(color: AppColors.neutrals),
            ),
          ),
          InkWell(
            onTap: deleteNotification,
            child: Text(
              "Delete all notification",
              style: AppText.smallText.copyWith(color: AppColors.neutrals),
            ),
          ),
          InkWell(
            onTap: selectItem,
            child: Text(
              "Select items",
              style: AppText.smallText.copyWith(color: AppColors.neutrals),
            ),
          ),
        ],
      ),
    );
  }
}

class SelectedNotificationPopupMenu extends StatelessWidget {
  final VoidCallback markSelectedAsRead;
  final VoidCallback deleteSelected;

  const SelectedNotificationPopupMenu({
    super.key,
    required this.deleteSelected,
    required this.markSelectedAsRead,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          InkWell(
            onTap: markSelectedAsRead,
            child: Text(
              "Mark selected as read",
              style: AppText.smallText.copyWith(color: AppColors.neutrals),
            ),
          ),
          InkWell(
            onTap: deleteSelected,
            child: Text(
              "Delete selected",
              style: AppText.smallText.copyWith(color: AppColors.neutrals),
            ),
          ),
        ],
      ),
    );
  }
}

void showNotificationDialog({
  required NotificationEntity notification,
  required BuildContext context,
}) {
  showDialog(
    context: context,
    builder: (context) {
      return Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
        child: Padding(
          padding: const EdgeInsets.all(13.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    notification.time,

                    style: AppText.tinyText.copyWith(color: AppColors.neutrals),
                  ),
                  InkWell(
                    child: Icon(Icons.close),
                    onTap: () {
                      context.pop();
                    },
                  ),
                ],
              ),
              Gap(29),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 21.5),
                child: Column(
                  children: [
                    Text(
                      notification.title,
                      textAlign: TextAlign.center,
                      style: AppText.smallText.copyWith(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Gap(17),
                    Text(
                      notification.description,
                      textAlign: TextAlign.center,
                      style: AppText.smallText.copyWith(
                        color: Color(0xff4B5563),
                      ),
                    ),
                  ],
                ),
              ),
              Gap(35 - 13),
            ],
          ),
        ),
      );
    },
  );
}
