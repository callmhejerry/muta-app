import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/user_app/features/analysis/bloc/analysis_screen_bloc/analysis_screen_bloc_state.dart';
import 'package:muta_app/user_app/features/analysis/data/repository/i_analysis_repository.dart';
import 'package:muta_app/user_app/features/diet/domain/repositories/i_diet_repository.dart';
import 'package:muta_app/user_app/features/home/blocs/home_bloc/home_bloc_state.dart';
import 'package:muta_app/user_app/features/home/domain/repositories/i_challenge_repository.dart';
import 'package:muta_app/user_app/features/home/domain/repositories/i_health_nugget_repository.dart';

import 'package:muta_app/user_app/features/workout_plans/domain/repositories/i_workout_plan_repository.dart';

import '../../../../../core/utils/app_logger.dart';
import '../../../subscription/data/repository/i_subscription_repository.dart';

class HomeBloc extends Cubit<HomeBlocState> {
  final IHealthNuggetRepository healthNuggetRepository;
  final IChallengeRepository challengeRepository;
  final IDietRepository dietRepository;
  final IWorkoutPlanRepository workoutPlanRepository;
  final IAnalysisrepository analysisrepository;
  final ISubscriptionRepository subscriptionRepository;

  HomeBloc({
    required this.healthNuggetRepository,
    required this.challengeRepository,
    required this.dietRepository,
    required this.subscriptionRepository,
    required this.workoutPlanRepository,
    required this.analysisrepository,
  }) : super(
         HomeBlocState(
           healthNugget: null,
           errorMessage: null,
           ongoingWorkoutplan: null,
           popularWorkoutPlan: null,
           recommendedDietPlan: null,
           recommendedWorkoutPlan: null,
           stateStatus: StateStatus.initial,
           dailyChallengeEntity: null,
           weeklyChallengeEntity: null,
           bmiData: null,
           couponBalance: null,
           sleepLogs: null,
         ),
       );

  Future<void> loadHomeScreen() async {
    if (state.stateStatus == StateStatus.loading) return;

    try {
      // throw 'something went wrong';
      emit(state.copyWith(stateStatus: StateStatus.loading));
      await Future.wait([
        _getHealthNugget(),
        _getWeeklyChallenge(),
        _getDailyChallenge(),
        _getRecommendedDietPlans(),
        _getPopularWorkoutplan(),
        _getRecommendedWorkoutPlan(),
        _loadSleepData(),
        _loadBMIData(),
        _getOnGoingWorkoutPlan(),
        _getCouponBalance(),
      ]);

      if (isClosed) return;
      emit(state.copyWith(stateStatus: StateStatus.success));
    } catch (e, s) {
      AppLogger.e('failed to load home screen', e, s);
      showErrorMessage(
        e.toString(),
        title: "Opss something went wrong",
        error: e,
        stackTrace: s,
      );
      if (state.bmiData == null &&
          state.dailyChallengeEntity == null &&
          state.healthNugget == null &&
          state.ongoingWorkoutplan == null &&
          state.popularWorkoutPlan == null &&
          state.recommendedDietPlan == null &&
          state.recommendedWorkoutPlan == null &&
          state.sleepLogs == null &&
          state.weeklyChallengeEntity == null) {
        if (!isClosed) emit(state.copyWith(stateStatus: StateStatus.error));
        return;
      }
      if (!isClosed) emit(state.copyWith(stateStatus: StateStatus.initial));
    }
  }

  Future<void> _getOnGoingWorkoutPlan() async {
    final activeWorkouts = await workoutPlanRepository.getActiveWorkoutPlans(
      page: 1,
      limit: 4,
    );
    if (!isClosed) emit(state.copyWith(ongoingWorkoutplan: activeWorkouts));
  }

  Future<void> _getCouponBalance() async {
    final couponBalance = await subscriptionRepository.getCouponBalance();
    if (!isClosed) emit(state.copyWith(couponBalance: couponBalance));
  }

  Future<void> _getHealthNugget() async {
    final healthNugget = await healthNuggetRepository.getHealthNugget();
    if (!isClosed) emit(state.copyWith(healthNugget: healthNugget));
  }

  Future<void> _getWeeklyChallenge() async {
    final weeklyChallenge = await challengeRepository
        .getWeeklyChallengeEntity();
    if (!isClosed) emit(state.copyWith(weeklyChallengeEntity: weeklyChallenge));
  }

  Future<void> _getDailyChallenge() async {
    final dailyChallengeFromBackend = await challengeRepository
        .getDailyChallengeEntity();
    if (!isClosed) {
      emit(state.copyWith(dailyChallengeEntity: dailyChallengeFromBackend));
    }
  }

  Future<void> _getRecommendedDietPlans() async {
    final recommendedDietPlans = await dietRepository.getRecommendedDietPlans();
    if (!isClosed) {
      emit(state.copyWith(recommendedDietPlan: recommendedDietPlans));
    }
  }

  Future<void> _getRecommendedWorkoutPlan() async {
    final recommendedWorkout = await workoutPlanRepository
        .getRecommendedWorkoutPlans(limit: 4, page: 1);

    if (!isClosed) {
      emit(state.copyWith(recommendedWorkoutPlan: recommendedWorkout));
    }
  }

  Future<void> _getPopularWorkoutplan() async {
    final popularWorkout = await workoutPlanRepository.getPopularWorkoutPlans(
      limit: 4,
      page: 1,
    );

    if (!isClosed) emit(state.copyWith(popularWorkoutPlan: popularWorkout));
  }

  Future<void> _loadSleepData() async {
    final result = await analysisrepository.getSleepData();
    if (!isClosed) emit(state.copyWith(sleepLogs: result));
  }

  Future<void> _loadBMIData() async {
    final result = await analysisrepository.getBmi();
    final weight = await analysisrepository.getCurrentWeight();
    final weightLoss = await analysisrepository.getWeightLoss();
    final weightImprovementTips = await analysisrepository
        .getWeightImprovementTips();

    final BMIData bmiData = BMIData(
      curentBMI: result,
      weightImprovementTips: weightImprovementTips,
      currentWeight: weight,
      weightGoalLoss: weightLoss,
    );
    if (!isClosed) emit(state.copyWith(bmiData: bmiData));
  }
}
