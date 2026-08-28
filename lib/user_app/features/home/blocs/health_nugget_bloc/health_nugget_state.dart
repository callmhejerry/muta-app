import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/user_app/features/home/domain/entities/health_nugget_entity.dart';

class HealthNuggetBlocState {
  final StateStatus stateStatus;
  final HealthNuggetEntity? healthNuggetEntity;

  HealthNuggetBlocState({
    required this.healthNuggetEntity,
    required this.stateStatus,
  });

  HealthNuggetBlocState copyWith({
    StateStatus? stateStatus,
    HealthNuggetEntity? healthNuggetEntity,
  }) {
    return HealthNuggetBlocState(
      healthNuggetEntity: healthNuggetEntity ?? this.healthNuggetEntity,
      stateStatus: stateStatus ?? this.stateStatus,
    );
  }
}
