import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/shared_features/coach/bloc/coach_verification_bloc/coach_verification_bloc_state.dart';
import 'package:muta_app/shared_features/coach/domain/repositories/coach_verification.dart';
import 'package:muta_app/shared_features/shared/service/file_upload_datasource.dart';
import 'package:muta_app/shared_features/shared/service/file_picker_service.dart';

class CoachVerificationBloc extends Cubit<CoachVerificationBlocState> {
  ICoachVerificationRepo coachVerificationRepo;
  FilePickerService filePickerService;
  FileUploadDatasource fileUploadDatasource;

  ValueNotifier<double>? idUploadProgress;
  ValueNotifier<double>? certUploadProgress;

  CoachVerificationBloc({
    required this.coachVerificationRepo,
    required this.filePickerService,
    required this.fileUploadDatasource,
  }) : super(
         CoachVerificationBlocState(
           cert: null,
           certUploadProgress: null,
           id: null,
           idUploadProgress: null,
           isPickingCert: false,
           isPickingId: false,
           stateStatus: StateStatus.initial,
         ),
       );

  Future<void> pickId() async {
    try {
      emit(state.copyWith(isPickingId: true));
      final id = await filePickerService.pickFile(
        allowedExtensions: ['jpg', 'jpeg', 'png', 'heic', 'pdf', 'doc', 'docx'],
        withData: true,
        allowCompression: true,
      );
      emit(state.copyWith(isPickingId: false, id: id));
    } catch (e, stackTrace) {
      showErrorMessage(
        e.toString(),
        title: "Failed to pick file",
        error: e,
        stackTrace: stackTrace,
      );
      emit(state.copyWith(isPickingId: false));
    }
  }

  Future<void> pickCert() async {
    try {
      emit(state.copyWith(isPickingCert: true));
      final cert = await filePickerService.pickFile(
        allowedExtensions: ['jpg', 'jpeg', 'png', 'heic', 'pdf', 'doc', 'docx'],
        withData: true,
        allowCompression: true,
      );
      emit(state.copyWith(isPickingCert: false, cert: cert));
    } catch (e, stackTrace) {
      showErrorMessage(
        e.toString(),
        title: "Failed to pick file",
        error: e,
        stackTrace: stackTrace,
      );
      emit(state.copyWith(isPickingCert: false));
    }
  }

  Future<void> upload({
    required int yearsOfExperience,
    required String fullName,
  }) async {
    if (state.id == null) {
      showInfoMessage("Please add an id document", title: 'Info');
      return;
    }
    if (state.cert == null) {
      showInfoMessage("Please add an id document", title: 'Info');
      return;
    }

    if (state.stateStatus == StateStatus.loading) return;

    try {
      certUploadProgress = ValueNotifier(0);
      idUploadProgress = ValueNotifier(0.0);

      emit(
        state.copyWith(
          stateStatus: StateStatus.loading,
          idUploadProgress: idUploadProgress,
          certUploadProgress: certUploadProgress,
        ),
      );
      final uploadResult = await Future.wait([
        fileUploadDatasource.uploadSingleImage(
          imageUrl: state.cert!.path!,
          onSendProgress: (sent, total) {
            certUploadProgress?.value = total > 0 ? sent / total : 0;
          },
        ),
        fileUploadDatasource.uploadSingleImage(
          imageUrl: state.id!.path!,
          onSendProgress: (sent, total) {
            idUploadProgress?.value = total > 0 ? sent / total : 0;
          },
        ),
      ], eagerError: true);

      final idUploadResult = FileUploadResult(
        fileUrl: uploadResult[1].$1,
        filedId: uploadResult[1].$2,
      );

      final certUploadResult = FileUploadResult(
        fileUrl: uploadResult[0].$1,
        filedId: uploadResult[0].$1,
      );

      final nameSplit = fullName.split(RegExp(r'\s+'));
      final firstName = nameSplit[0];
      final lastName = nameSplit[1];

      await coachVerificationRepo.submitVerificationApplication(
        cert: certUploadResult,
        id: idUploadResult,
        yearsOfExperience: yearsOfExperience,
        firstName: firstName,
        lastName: lastName,
      );

      emit(
        state.copyWith(
          stateStatus: StateStatus.success,
          idUploadProgress: null,
          certUploadProgress: null,
        ),
      );
    } catch (e, stackTrace) {
      showErrorMessage(
        e.toString(),
        title: 'Failed to submit application',
        error: e,
        stackTrace: stackTrace,
      );
      emit(
        state.copyWith(
          stateStatus: StateStatus.error,
          idUploadProgress: null,
          certUploadProgress: null,
        ),
      );
    }
  }
}
