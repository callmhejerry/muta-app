import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/features/user_profile/entites/user_entity.dart';

class PersonalOverviewBlocState {
  final bool inEditMode;
  final UserEntity? userEntity;
  final StateStatus stateStatus;

  PersonalOverviewBlocState({
    required this.inEditMode,
    required this.userEntity,
    required this.stateStatus,
  });

  PersonalOverviewBlocState copyWith({
    bool? inEditMode,
    UserEntity? userEntity,
    StateStatus? stateStatus,
  }) {
    return PersonalOverviewBlocState(
      inEditMode: inEditMode ?? this.inEditMode,
      userEntity: userEntity ?? this.userEntity,
      stateStatus: stateStatus ?? this.stateStatus,
    );
  }
}
