import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/features/coach/bloc/coach_verification_bloc/coach_verification_bloc_state.dart';
import 'package:muta_app/features/coach/domain/repo/coach_verification.dart';
import 'package:muta_app/features/shared/file_upload/file_upload_datasource.dart';
import 'package:muta_app/features/shared/service/file_picker_service.dart';

class CoachVerificationBloc extends Cubit<CoachVerificationBlocState> {
  ICoachVerificationRepo coachVerificationRepo;
  FilePickerService filePickerService;
  FileUploadDatasource fileUploadDatasource;

  CoachVerificationBloc({
    required this.coachVerificationRepo,
    required this.filePickerService,
    required this.fileUploadDatasource,
  }) : super(CoachVerificationBlocState());
}
