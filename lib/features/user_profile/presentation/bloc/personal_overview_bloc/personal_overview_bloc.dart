import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/features/user_profile/entites/user_entity.dart';
import 'package:muta_app/features/user_profile/model/repository/user_repository.dart';
import 'package:muta_app/features/user_profile/presentation/bloc/personal_overview_bloc/personal_overview_bloc_state.dart';

class PersonalOverviewBloc extends Cubit<PersonalOverviewBlocState> {
  final UserRepository userRepository;
  late final StreamSubscription<UserEntity?> userSubscription;

  PersonalOverviewBloc({required this.userRepository})
    : super(
        PersonalOverviewBlocState(
          inEditMode: false,
          stateStatus: StateStatus.initial,
          userEntity: userRepository.user,
        ),
      ) {
    userSubscription = userRepository.userStream.listen((user) {
      emit(state.copyWith(userEntity: user));
    });
  }

  void toggleEditMode() {
    final inEditMode = state.inEditMode;
    emit(state.copyWith(inEditMode: !inEditMode));
  }

  @override
  Future<void> close() {
    userSubscription.cancel();
    return super.close();
  }
}
