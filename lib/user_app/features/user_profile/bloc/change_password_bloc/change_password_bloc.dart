// CREATE A CUBIT WHICH HANDLES CHANGE PASSWORD LOGIC
import 'package:bloc/bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/user_app/features/user_profile/bloc/change_password_bloc/change_password_state.dart';
import 'package:muta_app/user_app/features/user_profile/domain/repositories/user_repository.dart';

class ChangePasswordBloc extends Cubit<ChangePasswordState> {
  final IUserRepository userRepository;
  ChangePasswordBloc({required this.userRepository})
    : super(
        ChangePasswordState(
          error: null,
          errorMessage: null,
          stateStatus: StateStatus.initial,
        ),
      );

  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    if (state.stateStatus == StateStatus.loading) return;
    try {
      emit(state.copyWith(stateStatus: StateStatus.loading));
      await userRepository.changePassword(
        oldPassword: oldPassword,
        newPassword: newPassword,
      );
      emit(state.copyWith(stateStatus: StateStatus.success));
      showSuccessMessage("Password changed successfully");
    } catch (e, stackTrace) {
      showErrorMessage(
        e.toString(),
        title: "Failed to change password",
        error: e,
        stackTrace: stackTrace,
      );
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
