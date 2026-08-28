import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/user_app/features/home/blocs/health_nugget_bloc/health_nugget_state.dart';
import 'package:muta_app/user_app/features/home/domain/repositories/i_health_nugget_repository.dart';
import 'package:muta_app/user_app/features/home/domain/entities/health_nugget_entity.dart';

class HealthNuggetBloc extends Cubit<HealthNuggetBlocState> {
  final IHealthNuggetRepository healthNuggetRepository;

  late final StreamSubscription<HealthNuggetEntity>
  _healthNuggetStreamSubscription;

  HealthNuggetBloc({required this.healthNuggetRepository})
    : super(
        HealthNuggetBlocState(
          healthNuggetEntity: null,
          stateStatus: StateStatus.initial,
        ),
      ) {
    _healthNuggetStreamSubscription = healthNuggetRepository.healthNuggetStream
        .listen((healthNuggetEntity) {
          emit(
            state.copyWith(
              healthNuggetEntity: healthNuggetEntity,
              stateStatus: StateStatus.success,
            ),
          );
        });
  }

  Future<void> getHealthNugget() async {
    if (state.stateStatus == StateStatus.loading) return;
    try {
      emit(state.copyWith(stateStatus: StateStatus.loading));
      final healthNugget = await healthNuggetRepository.getHealthNugget();
      emit(
        state.copyWith(
          healthNuggetEntity: healthNugget,
          stateStatus: StateStatus.success,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          stateStatus: StateStatus.error,
          healthNuggetEntity: null,
        ),
      );
    }
  }

  Future<void> increaseShareCount({required String id}) async {
    if (state.healthNuggetEntity == null) return;
    final shareCount = state.healthNuggetEntity!.shares;
    emit(
      state.copyWith(
        healthNuggetEntity: state.healthNuggetEntity?.copyWith(
          shares: shareCount + 1,
        ),
      ),
    );
    try {
      await healthNuggetRepository.increaseShareCount(id: id);
    } catch (e) {
      emit(
        state.copyWith(
          healthNuggetEntity: state.healthNuggetEntity?.copyWith(
            shares: shareCount,
          ),
        ),
      );
    }
  }

  Future<void> increaseDownloadCount({required String id}) async {
    if (state.healthNuggetEntity == null) return;
    final downloadCount = state.healthNuggetEntity!.downloads;
    emit(
      state.copyWith(
        healthNuggetEntity: state.healthNuggetEntity?.copyWith(
          downloads: downloadCount + 1,
        ),
      ),
    );
    try {
      await healthNuggetRepository.increaseShareCount(id: id);
    } catch (e) {
      emit(
        state.copyWith(
          healthNuggetEntity: state.healthNuggetEntity?.copyWith(
            downloads: downloadCount,
          ),
        ),
      );
    }
  }

  Future<void> likeAndUnlike({required String id}) async {
    if (state.healthNuggetEntity == null) return;
    final hasLiked = state.healthNuggetEntity!.hasLiked;
    final likes = state.healthNuggetEntity!.likes;
    emit(
      state.copyWith(
        healthNuggetEntity: state.healthNuggetEntity?.copyWith(
          likes: hasLiked ? likes - 1 : likes + 1,
          hasLiked: !hasLiked,
        ),
      ),
    );
    try {
      await healthNuggetRepository.likeAndUnlikeHealthNugget(id: id);
    } catch (e, stackTrace) {
      emit(
        state.copyWith(
          healthNuggetEntity: state.healthNuggetEntity?.copyWith(
            likes: likes,
            hasLiked: hasLiked,
          ),
        ),
      );
      showErrorMessage(e.toString(), error: e, stackTrace: stackTrace);
    }
  }

  @override
  Future<void> close() {
    _healthNuggetStreamSubscription.cancel();
    return super.close();
  }
}
