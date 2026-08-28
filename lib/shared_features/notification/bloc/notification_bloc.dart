import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/shared_features/notification/bloc/notification_bloc_state.dart';
import 'package:muta_app/shared_features/notification/domain/entities/notification_entity.dart';
import 'package:muta_app/shared_features/notification/domain/repository/i_notification_repository.dart';
import 'package:muta_app/shared_features/shared/service/loader_service.dart';
import 'package:muta_app/locator.dart';

class NotificationBloc extends Cubit<NotificationBlocState> {
  final INotificationRepository notificationRepository;
  final LoaderService loaderService;

  NotificationBloc({
    required this.notificationRepository,
    required this.loaderService,
  }) : super(
         NotificationBlocState(
           unreadNotificationCount: null,
           error: null,
           errorMessage: null,
           inSelectMode: false,
           notifications: null,
           selectedItems: [],
           stateStatus: StateStatus.initial,
         ),
       );

  Future<void> getUnreadNotification() async {
    try {
      final unreadNotificationCount = await notificationRepository
          .getUnreadNotificationCount();
      emit(state.copyWith(unreadNotificationCount: unreadNotificationCount));
    } catch (_) {}
  }

  Future<void> markSingleNotificationAsRead({
    required NotificationEntity notification,
  }) async {
    notification.markAsRead();
    try {
      await notificationRepository.markNotificationsAsRead(
        notificationIds: [notification.id],
      );
      await getUnreadNotification();
    } catch (_) {}
  }

  Future<void> getNotifications() async {
    if (state.stateStatus == StateStatus.loading) return;
    try {
      if (state.notifications == null ||
          state.stateStatus == StateStatus.empty) {
        emit(state.copyWith(stateStatus: StateStatus.loading));
      }
      final notiications = await notificationRepository.getNotifications();

      emit(
        state.copyWith(
          notifications: notiications,
          stateStatus: notiications.isEmpty
              ? StateStatus.empty
              : StateStatus.success,
        ),
      );
    } catch (e, stackTrace) {
      if (state.notifications != null) {
        showErrorMessage(e.toString(), error: e, stackTrace: stackTrace);
      } else {
        emit(
          state.copyWith(
            error: e,
            errorMessage: e.toString(),
            stateStatus: StateStatus.error,
          ),
        );
      }
    }
  }

  void enterSelectMode() {
    if (state.notifications != null && state.notifications!.isNotEmpty) {
      emit(state.copyWith(inSelectMode: true));
    }
  }

  void exitFromSelectMode() {
    if (state.inSelectMode) {
      emit(state.copyWith(inSelectMode: false, selectedItems: []));
    }
  }

  void toggleSelectNotification({required NotificationEntity notification}) {
    final selectedNotifications = List<NotificationEntity>.from(
      state.selectedItems,
    );
    if (!selectedNotifications.contains(notification)) {
      selectedNotifications.add(notification);
    } else {
      selectedNotifications.remove(notification);
    }

    emit(state.copyWith(selectedItems: selectedNotifications));
  }

  Future<void> markAllNotificationsAsRead() async {
    if (state.notifications != null && state.notifications!.isNotEmpty) {
      final prevNotifications = List<NotificationEntity>.from(
        state.notifications!,
      );
      final readNotifications = state.notifications!.map((notification) {
        return notification.copyWith(isRead: true);
      }).toList();

      emit(state.copyWith(notifications: readNotifications));
      try {
        await notificationRepository.markAllNotificationsAsRead();
        await getUnreadNotification();
      } catch (e, stackTrace) {
        showErrorMessage(e.toString(), error: e, stackTrace: stackTrace);
        emit(state.copyWith(notifications: prevNotifications));
      }
    }
  }

  Future<void> deleteAllNotification() async {
    final loader = sl<LoaderService>();
    if (state.notifications != null && state.notifications!.isNotEmpty) {
      try {
        loader.show(message: "Loading...");
        await notificationRepository.deleteAllNotification();
      } catch (e, stackTrace) {
        showErrorMessage(e.toString(), error: e, stackTrace: stackTrace);
      } finally {
        loader.hide();
      }
    }
  }

  Future<void> deleteSelectedNotifications() async {
    if (state.inSelectMode && state.selectedItems.isNotEmpty) {
      final notificationsToDelete = state.selectedItems
          .map((n) => n.id)
          .toList();

      try {
        await notificationRepository.deleteSelectedNotifications(
          notiifcationIds: notificationsToDelete,
        );
        final notifications = [
          if (state.notifications != null) ...state.notifications!,
        ];
        for (var notification in state.selectedItems) {
          notifications.remove(notification);
        }
        emit(
          state.copyWith(
            notifications: notifications,
            inSelectMode: false,
            selectedItems: [],
          ),
        );
      } catch (e, stackTrace) {
        showErrorMessage(e.toString(), error: e, stackTrace: stackTrace);
      }
    }
  }

  Future<void> markSelectedNotificationsAsRead() async {
    if (state.inSelectMode && state.selectedItems.isNotEmpty) {
      final selectedNotifications = state.selectedItems;

      try {
        for (var notification in state.selectedItems) {
          notification.markAsRead();
        }
        emit(state.copyWith(inSelectMode: false, selectedItems: []));

        final notificationsToMarkAsRead = selectedNotifications
            .map((n) => n.id)
            .toList();

        await notificationRepository.markNotificationsAsRead(
          notificationIds: notificationsToMarkAsRead,
        );
        await getUnreadNotification();
        emit(state.copyWith(inSelectMode: false, selectedItems: []));
      } catch (e, stackTrace) {
        for (var notification in selectedNotifications) {
          notification.markAsUnRead();
        }
        showErrorMessage(e.toString(), error: e, stackTrace: stackTrace);
      }
    }
  }
}
