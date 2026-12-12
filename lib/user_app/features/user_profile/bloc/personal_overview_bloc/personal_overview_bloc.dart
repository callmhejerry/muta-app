import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/shared_features/shared/service/image_service.dart';
import 'package:muta_app/user_app/features/user_profile/domain/entities/user_entity.dart';
import 'package:muta_app/user_app/features/user_profile/domain/repositories/user_repository.dart';
import 'package:muta_app/user_app/features/user_profile/bloc/personal_overview_bloc/personal_overview_bloc_state.dart';

class PersonalOverviewBloc extends Cubit<PersonalOverviewBlocState> {
  final IUserRepository userRepository;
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
      emit(state.copyWith(isUploadingImage: true));
      final image = await imageService.pickAndProcessImage();
      selectedImageNotifier.value = image;
      if (image != null) {
        await userRepository.updateProfileImage(imageUrl: image.path);
        emit(state.copyWith(isUploadingImage: false));
        selectedImageNotifier.value = null;
      }
    } catch (e, stackTrace) {
      if (isClosed) return;
      emit(state.copyWith(isUploadingImage: false));
      selectedImageNotifier.value = null;
      showErrorMessage(e.toString(), error: e, stackTrace: stackTrace);
    }
  }

  void enterEditMode() {
    if (!state.inEditMode) emit(state.copyWith(inEditMode: true));
  }

  void toggleEditMode() {
    final inEditMode = state.inEditMode;
    emit(state.copyWith(inEditMode: !inEditMode));
  }

  void saveCoach({
    required String? name,
    required String? gender,
    required int? yearsOfExp,
    required String? location,
    required List<String> specialty,
  }) async {
    if (state.stateStatus == StateStatus.loading) return;
    try {
      emit(state.copyWith(stateStatus: StateStatus.loading));
      // A single-word name used to throw a RangeError here, so saving
      // (including specialties, #1) silently failed.
      final nameSplit = name
          ?.trim()
          .split(RegExp(r"\s+"))
          .where((part) => part.isNotEmpty)
          .toList();
      final firstName = (nameSplit?.isNotEmpty ?? false)
          ? nameSplit!.first
          : null;
      final lasName = (nameSplit != null && nameSplit.length > 1)
          ? nameSplit.sublist(1).join(' ')
          : null;

      await userRepository.updateCoachProfile(
        firstName: firstName,
        lasName: lasName,
        gender: gender,
        location: location,
        specialty: specialty,
        yearsOfExperience: yearsOfExp,
      );

      emit(state.copyWith(stateStatus: StateStatus.success));
      showInfoMessage('Saved');
      toggleEditMode();
    } catch (e, stackTrace) {
      showErrorMessage(
        e.toString(),
        title: "Failed to update infomation",
        error: e,
        stackTrace: stackTrace,
      );
      emit(state.copyWith(stateStatus: StateStatus.error));
    }
  }

  void save({
    required String? name,
    required String? gender,
    required int? age,
    required String? weight,
    required String? height,
    required List<String> fitnessGoals,
  }) async {
    if (state.stateStatus == StateStatus.loading) return;
    try {
      emit(state.copyWith(stateStatus: StateStatus.loading));
      // A single-word name used to throw a RangeError here, so saving
      // (including specialties, #1) silently failed.
      final nameSplit = name
          ?.trim()
          .split(RegExp(r"\s+"))
          .where((part) => part.isNotEmpty)
          .toList();
      final firstName = (nameSplit?.isNotEmpty ?? false)
          ? nameSplit!.first
          : null;
      final lasName = (nameSplit != null && nameSplit.length > 1)
          ? nameSplit.sublist(1).join(' ')
          : null;

      await userRepository.updateUserProfile(
        firstName: firstName,
        lasName: lasName,
        gender: gender,
        focusArea: fitnessGoals,
        age: age,
        height: height,
        weight: double.tryParse(weight ?? ''),
      );

      emit(state.copyWith(stateStatus: StateStatus.success));
      showInfoMessage('Saved');
      toggleEditMode();
    } catch (e, stackTrace) {
      showErrorMessage(
        e.toString(),
        title: "Failed to update infomation",
        error: e,
        stackTrace: stackTrace,
      );
      emit(state.copyWith(stateStatus: StateStatus.error));
    }
  }

  @override
  Future<void> close() {
    userSubscription.cancel();
    selectedImageNotifier.dispose();
    return super.close();
  }
}
