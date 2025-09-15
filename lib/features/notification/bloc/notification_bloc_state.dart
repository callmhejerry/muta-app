import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/features/notification/domain/entities/notification_entity.dart';

class NotificationBlocState {
  final bool inSelectMode;
  final List<NotificationEntity>? notifications;
  final List<NotificationEntity> selectedItems;
  final StateStatus stateStatus;
  final dynamic error;
  final String? errorMessage;

  NotificationBlocState({
    required this.error,
    required this.errorMessage,
    required this.inSelectMode,
    required this.notifications,
    required this.stateStatus,
    required this.selectedItems,
  });

  NotificationBlocState copyWith({
    bool? inSelectMode,
    List<NotificationEntity>? notifications,
    StateStatus? stateStatus,
    dynamic error,
    String? errorMessage,
    List<NotificationEntity>? selectedItems,
  }) {
    return NotificationBlocState(
      error: error ?? this.error,
      selectedItems: selectedItems ?? this.selectedItems,
      errorMessage: errorMessage ?? this.errorMessage,
      inSelectMode: inSelectMode ?? this.inSelectMode,
      notifications: notifications ?? this.notifications,
      stateStatus: stateStatus ?? this.stateStatus,
    );
  }
}
