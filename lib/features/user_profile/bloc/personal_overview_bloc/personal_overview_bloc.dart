import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/features/shared/service/image_service.dart';
import 'package:muta_app/features/user_profile/entites/user_entity.dart';
import 'package:muta_app/features/user_profile/model/repository/user_repository.dart';
import 'package:muta_app/features/user_profile/bloc/personal_overview_bloc/personal_overview_bloc_state.dart';

class PersonalOverviewBloc extends Cubit<PersonalOverviewBlocState> {
  final UserRepository userRepository;
  final ImageService imageService;
  late final StreamSubscription<UserEntity?> userSubscription;

  late final ValueNotifier<File?> selectedImageNotifier;

  PersonalOverviewBloc({
    required this.userRepository,
    required this.imageService,
  }) : super(
         PersonalOverviewBlocState(
           inEditMode: false,
           stateStatus: StateStatus.initial,
           userEntity: userRepository.user,
           isUploadingImage: false,
         ),
       ) {
    userSubscription = userRepository.userStream.listen((user) {
      emit(state.copyWith(userEntity: user));
    });
    selectedImageNotifier = ValueNotifier(null);
  }

  void uploadImage() async {
    if (state.isUploadingImage) return;
    try {
      final image = await imageService.pickAndProcessImage();
      selectedImageNotifier.value = image;
      if (image != null) {
        emit(state.copyWith(isUploadingImage: true));
        await userRepository.updateProfileImage(imageUrl: image.path);
        emit(state.copyWith(isUploadingImage: false));
        selectedImageNotifier.value = null;
      }
    } catch (e) {
      emit(state.copyWith(isUploadingImage: false));
      selectedImageNotifier.value = null;
      showErrorMessage(e.toString());
    }
  }

  void toggleEditMode() {
    final inEditMode = state.inEditMode;
    emit(state.copyWith(inEditMode: !inEditMode));
  }

  void saveCoach({
    required String? name,
    required String? gender,
    required String? yearsOfExp,
    required String? location,
    required List<String> specialty,
  }) {}

  void save({
    required String? name,
    required String? gender,
    required String? age,
    required String? weight,
    required String? height,
    required List<String> fitnessGoals,
  }) async {}

  @override
  Future<void> close() {
    userSubscription.cancel();
    selectedImageNotifier.dispose();
    return super.close();
  }
}
