import 'package:flutter/cupertino.dart';
import 'package:muta_app/core/enums/state_status.dart';

import '../../../shared/service/file_picker_service.dart';

class CoachVerificationBlocState {
  final StateStatus stateStatus;
  final bool isPickingId;
  final bool isPickingCert;
  final ValueNotifier<double>? idUploadProgress;
  final ValueNotifier<double>? certUploadProgress;

  final PickedFile? id;
  final PickedFile? cert;

  CoachVerificationBlocState({
    required this.cert,
    required this.certUploadProgress,
    required this.id,
    required this.idUploadProgress,
    required this.isPickingCert,
    required this.isPickingId,
    required this.stateStatus,
  });

  CoachVerificationBlocState copyWith({
    StateStatus? stateStatus,
    bool? isPickingId,
    bool? isPickingCert,
    ValueNotifier<double>? idUploadProgress,
    ValueNotifier<double>? certUploadProgress,
    PickedFile? id,
    PickedFile? cert,
  }) {
    return CoachVerificationBlocState(
      cert: cert ?? this.cert,
      certUploadProgress: certUploadProgress,
      id: id ?? this.id,
      idUploadProgress: idUploadProgress,
      isPickingCert: isPickingCert ?? this.isPickingCert,
      isPickingId: isPickingId ?? this.isPickingId,
      stateStatus: stateStatus ?? this.stateStatus,
    );
  }
}
