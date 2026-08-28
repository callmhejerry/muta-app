import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/user_app/features/analysis/bloc/analysis_screen_bloc/analysis_screen_bloc_state.dart';
import 'package:muta_app/user_app/features/analysis/entities/sleep_log_entity.dart';
import 'package:muta_app/user_app/features/diet/domain/entities/diet_plan_entity.dart';
import 'package:muta_app/user_app/features/home/domain/entities/daily_challenge.dart';
import 'package:muta_app/user_app/features/home/domain/entities/health_nugget_entity.dart';
import 'package:muta_app/user_app/features/home/domain/entities/weekly_challenge_entity.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/entities/active_workout_plan_entity.dart';
import 'package:muta_app/user_app/features/workout_plans/domain/entities/workout_plan_entity.dart';

import '../../../subscription/data/models/coupon_balance_response_dto.dart';

class HomeBlocState {
  final StateStatus stateStatus;
  final HealthNuggetEntity? healthNugget;
  final WeeklyChallengeEntity? weeklyChallengeEntity;
  final DailyChallengeEntity? dailyChallengeEntity;
  final List<ActiveWorkoutPlanEntity>? ongoingWorkoutplan;
  final List<WorkoutPlanEntity>? recommendedWorkoutPlan;
  final List<DietPlanEntity>? recommendedDietPlan;
  final List<WorkoutPlanEntity>? popularWorkoutPlan;
  final List<SleepLogEntity>? sleepLogs;
  final CouponBalanceResponseDTO? couponBalance;
  final BMIData? bmiData;
  final String? errorMessage;

  HomeBlocState({
    required this.healthNugget,
    required this.bmiData,
    required this.sleepLogs,
    required this.ongoingWorkoutplan,
    required this.popularWorkoutPlan,
    required this.recommendedDietPlan,
    required this.recommendedWorkoutPlan,
    required this.stateStatus,
    required this.weeklyChallengeEntity,
    required this.dailyChallengeEntity,
    required this.errorMessage,
    required this.couponBalance,
  });

  HomeBlocState copyWith({
    StateStatus? stateStatus,
    List<ActiveWorkoutPlanEntity>? ongoingWorkoutplan,
    List<DietPlanEntity>? ongoingDietPlan,
    HealthNuggetEntity? healthNugget,
    List<WorkoutPlanEntity>? recommendedWorkoutPlan,
    List<WorkoutPlanEntity>? popularWorkoutPlan,
    List<DietPlanEntity>? recommendedDietPlan,
    WeeklyChallengeEntity? weeklyChallengeEntity,
    DailyChallengeEntity? dailyChallengeEntity,
    BMIData? bmiData,
    List<SleepLogEntity>? sleepLogs,
    String? errorMessage,
    CouponBalanceResponseDTO? couponBalance,
  }) {
    return HomeBlocState(
      couponBalance: couponBalance ?? this.couponBalance,
      errorMessage: errorMessage ?? this.errorMessage,
      bmiData: bmiData ?? this.bmiData,
      sleepLogs: sleepLogs ?? this.sleepLogs,
      healthNugget: healthNugget ?? this.healthNugget,
      dailyChallengeEntity: dailyChallengeEntity ?? this.dailyChallengeEntity,
      weeklyChallengeEntity:
          weeklyChallengeEntity ?? this.weeklyChallengeEntity,
      ongoingWorkoutplan: ongoingWorkoutplan ?? this.ongoingWorkoutplan,
      popularWorkoutPlan: popularWorkoutPlan ?? this.popularWorkoutPlan,
      recommendedDietPlan: recommendedDietPlan ?? this.recommendedDietPlan,
      recommendedWorkoutPlan:
          recommendedWorkoutPlan ?? this.recommendedWorkoutPlan,
      stateStatus: stateStatus ?? this.stateStatus,
    );
  }
}
