import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/user_app/features/user_profile/domain/entities/user_entity.dart';

class PersonalOverviewBlocState {
  final bool inEditMode;
  final UserEntity? userEntity;
  final StateStatus stateStatus;
  final bool isUploadingImage;

  PersonalOverviewBlocState({
    required this.inEditMode,
    required this.userEntity,
    required this.stateStatus,
    required this.isUploadingImage,
  });

  PersonalOverviewBlocState copyWith({
    bool? inEditMode,
    UserEntity? userEntity,
    StateStatus? stateStatus,
    bool? isUploadingImage,
  }) {
    return PersonalOverviewBlocState(
      inEditMode: inEditMode ?? this.inEditMode,
      userEntity: userEntity ?? this.userEntity,
      isUploadingImage: isUploadingImage ?? this.isUploadingImage,
      stateStatus: stateStatus ?? this.stateStatus,
    );
  }
}
