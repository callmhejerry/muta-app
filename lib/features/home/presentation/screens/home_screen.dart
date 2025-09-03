import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:marquee/marquee.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/analysis/bloc/analysis_screen_bloc/analysis_screen_bloc.dart';
import 'package:muta_app/features/analysis/bloc/analysis_screen_bloc/analysis_screen_bloc_state.dart';
import 'package:muta_app/features/home/blocs/daily_challenge_bloc/daily_challenge_bloc.dart';
import 'package:muta_app/features/home/blocs/health_nugget_bloc/health_nugget_bloc.dart';
import 'package:muta_app/features/home/blocs/health_nugget_bloc/health_nugget_state.dart';
import 'package:muta_app/features/home/blocs/recommended_diet_bloc/recommend_diet_bloc.dart';
import 'package:muta_app/features/home/blocs/recommended_diet_bloc/recommended_diet_bloc_state.dart';
import 'package:muta_app/features/home/blocs/recommended_workout_plans_bloc/recommended_workout_plan_bloc_state.dart';
import 'package:muta_app/features/home/blocs/recommended_workout_plans_bloc/recommended_workout_plans_bloc.dart';
import 'package:muta_app/features/home/blocs/user_bottom_navigation_bloc/user_bottom_navigation_bloc.dart';
import 'package:muta_app/features/home/blocs/weekly_challenge_bloc/weekly_challenge_bloc.dart';
import 'package:muta_app/features/home/presentation/widgets/challenge_row.dart';
import 'package:muta_app/features/home/presentation/widgets/current_plan_card.dart';
import 'package:muta_app/features/diet/presentation/widgets/diet_card.dart';
import 'package:muta_app/features/home/presentation/widgets/health_nugget_card.dart';
import 'package:muta_app/features/muta_store/presentation/screen/muta_store_screen.dart';
import 'package:muta_app/features/workout_plans/entities/workout_plan_entity.dart';
import 'package:muta_app/features/workout_plans/presentation/widgets/workout_plan_card.dart';
import 'package:muta_app/features/home/presentation/widgets/quick_stat_card.dart';
import 'package:muta_app/features/notification/screen/notification_screen.dart';
import 'package:muta_app/features/user_profile/model/repository/user_repository.dart';
import 'package:muta_app/locator.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';

class HomeScreen extends StatefulWidget {
  static const name = 'home';
  static const path = '/home';
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    final WeeklyChallengeBloc weeklyChallengeBloc =
        context.read<WeeklyChallengeBloc>();
    final DailyChallengeBloc dailyChallengeBloc =
        context.read<DailyChallengeBloc>();
    final HealthNuggetBloc healthNuggetBloc = context.read<HealthNuggetBloc>();
    final RecommendDietBloc recommendDietBloc =
        context.read<RecommendDietBloc>();
    final RecommendedWorkoutPlansBloc recommendedWorkoutPlanBloc =
        context.read<RecommendedWorkoutPlansBloc>();
    final AnalysisScreenBloc analysisScreenBloc =
        context.read<AnalysisScreenBloc>();

    healthNuggetBloc.getHealthNugget();
    weeklyChallengeBloc.getWeeklyChallenge();
    dailyChallengeBloc.getDailyChallenge();
    recommendDietBloc.getRecommendedDietPlans();
    recommendedWorkoutPlanBloc.getWorkoutPlans();
    analysisScreenBloc.loadAnalysisData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.only(
                top: 15.63,
                bottom: 15.63,
                left: 20,
                right: 20,
              ),
              child: StreamBuilder(
                initialData: sl<UserRepository>().user,
                stream: sl<UserRepository>().userStream,
                builder: (context, asyncSnapshot) {
                  final user = asyncSnapshot.data;
                  return Row(
                    children: [
                      ClipOval(
                        child: Container(
                          height: 36,
                          width: 36,
                          color: AppColors.primaryColor,
                          child:
                              user?.image?.imageUrl != null
                                  ? CachedNetworkImage(
                                    imageUrl: user!.image!.imageUrl!,
                                  )
                                  : null,
                        ),
                      ),
                      Gap(10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Good morning, ${user?.firstName ?? ''}",
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                height: 1.6,
                              ),
                            ),
                            SizedBox(
                              height: 19,
                              child: Marquee(
                                text: 'Remember to drink water this morning',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                                scrollAxis: Axis.horizontal,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                blankSpace: 10.0,
                                velocity: 100.0,
                                pauseAfterRound: Duration(seconds: 1),
                                startPadding: 0.0,
                                accelerationDuration: Duration(seconds: 3),
                                accelerationCurve: Curves.linear,
                                decelerationDuration: Duration(
                                  milliseconds: 500,
                                ),
                                decelerationCurve: Curves.easeOut,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Gap(20),
                      InkWell(
                        onTap: () {
                          context.pushNamed(MutaStoreScreen.name);
                        },
                        child: SvgPicture.asset('assets/svgs/store.svg'),
                      ),
                      Gap(20),
                      InkWell(
                        onTap: () {
                          context.pushNamed(NotificationScreen.name);
                        },
                        child: Badge(
                          child: Icon(
                            Icons.notifications_outlined,
                            color: Color(0xff777777),
                            size: 24,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BlocBuilder<HealthNuggetBloc, HealthNuggetBlocState>(
                      builder: (context, state) {
                        if (state.healthNuggetEntity != null) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 20.0),
                            child: HealthNuggetCard(
                              healthNuggetEntity: state.healthNuggetEntity!,
                            ),
                          );
                        }
                        return SizedBox.shrink();
                      },
                    ),

                    Padding(
                      padding: const EdgeInsets.only(
                        left: 20.0,
                        right: 20,
                        bottom: 20,
                      ),
                      child: ChallengeRow(),
                    ),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Text(
                        "Continue Plan",
                        style: AppText.bodyBase.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Gap(8),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: CurrentPlanCard(
                        subTitle: '',
                        title: '',
                        image: '',
                        onTap: () {},
                      ),
                    ),
                    Gap(20),

                    BlocBuilder<AnalysisScreenBloc, AnalysisScreenBlocState>(
                      builder: (context, state) {
                        if (state.bmiData.data != null ||
                            state.sleepData.data != null) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20.0,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Quick Stats (Last 7 days)',
                                      style: AppText.smallText.copyWith(
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.brandBlack,
                                      ),
                                    ),
                                    InkWell(
                                      onTap: () {
                                        context
                                            .read<UserBottomNavigationBloc>()
                                            .onTap(context: context, index: 4);
                                      },
                                      child: Text(
                                        'Go to Analysis',
                                        style: AppText.smallText.copyWith(
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.primaryColor,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Gap(8),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20.0,
                                ),
                                child: QuickStatCard(),
                              ),
                              Gap(20),
                            ],
                          );
                        }

                        if (state.bmiData.status == StateStatus.initial &&
                            state.sleepData.status == StateStatus.initial) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20.0,
                            ),
                            child: Column(
                              children: [
                                Container(
                                  height: 158,
                                  padding: EdgeInsets.all(13),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(7),
                                    color: Colors.white,
                                    border: Border.all(
                                      color: Color(0xffE9E9E9),
                                    ),
                                  ),
                                  child: Shimmer.fromColors(
                                    baseColor: Colors.grey[300]!,
                                    highlightColor: Colors.grey[100]!,
                                    child: Row(
                                      spacing: 13,
                                      children: [
                                        Expanded(
                                          flex: 132,
                                          child: Container(
                                            clipBehavior: Clip.antiAlias,

                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  BorderRadius.circular(7),
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 199,
                                          child: Container(
                                            clipBehavior: Clip.antiAlias,

                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  BorderRadius.circular(7),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),

                                Gap(20),
                              ],
                            ),
                          );
                        }

                        return SizedBox.shrink();
                      },
                    ),

                    /// RECOMMENDED WORKOUT PLANS SECTION
                    BlocBuilder<
                      RecommendedWorkoutPlansBloc,
                      RecommendedWorkoutPlanBlocState
                    >(
                      builder: (context, state) {
                        if (state.recommendedWorkoutPlans.isNotEmpty) {
                          return Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20.0,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          'Recommended Plans',
                                          style: AppText.smallText.copyWith(
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.brandBlack,
                                          ),
                                        ),
                                        Tooltip(
                                          triggerMode: TooltipTriggerMode.tap,
                                          margin: EdgeInsets.symmetric(
                                            horizontal: 50,
                                          ),
                                          verticalOffset: 30,
                                          preferBelow: false,
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 16,
                                            vertical: 10,
                                          ),
                                          waitDuration: Duration(
                                            milliseconds: 1500,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(
                                              7,
                                            ),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Color(
                                                  0xff777777,
                                                ).withValues(alpha: .25),
                                                blurRadius: 4,
                                                spreadRadius: 0,
                                                offset: Offset(0, 4),
                                              ),
                                            ],
                                          ),
                                          textStyle: AppText.tinyText.copyWith(
                                            color: Color(0xff4b5563),
                                          ),

                                          message:
                                              'The selection of these workout plans are based on the goals you provided when you signed up.',
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Icon(
                                              Icons.info_outline,
                                              color: Color(0xff777777),
                                              size: 18,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    InkWell(
                                      onTap: () {
                                        context
                                            .read<UserBottomNavigationBloc>()
                                            .onTap(context: context, index: 2);
                                      },
                                      child: Text(
                                        'View all',
                                        style: AppText.smallText.copyWith(
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.primaryColor,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Gap(8),
                              SizedBox(
                                height: 151,
                                child: ListView.separated(
                                  separatorBuilder: (context, index) => Gap(24),
                                  padding: EdgeInsets.symmetric(horizontal: 20),
                                  itemBuilder: (context, index) {
                                    final workoutPlan =
                                        state.recommendedWorkoutPlans[index];
                                    return WorkoutPlanCard(
                                      workoutPlanEntity: workoutPlan,
                                    );
                                  },
                                  itemCount:
                                      state.recommendedWorkoutPlans.length,
                                  scrollDirection: Axis.horizontal,
                                ),
                              ),
                              Gap(20),
                            ],
                          );
                        }
                        if (state.stateStatus == StateStatus.loading) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                height: 151,
                                child: Shimmer.fromColors(
                                  baseColor: Colors.grey[300]!,
                                  highlightColor: Colors.grey[100]!,
                                  child: ListView.separated(
                                    itemCount: 4,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 20,
                                    ),
                                    itemBuilder: (context, index) {
                                      return Container(
                                        width: 280,
                                        clipBehavior: Clip.antiAlias,
                                        height: 151,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(
                                            7,
                                          ),
                                        ),
                                      );
                                    },
                                    separatorBuilder:
                                        (context, index) => Gap(20),
                                  ),
                                ),
                              ),
                              Gap(20),
                            ],
                          );
                        }

                        return SizedBox.shrink();
                      },
                    ),

                    /// POPULAR WORKOUT PLANS SECTION
                    BlocBuilder<
                      RecommendedWorkoutPlansBloc,
                      RecommendedWorkoutPlanBlocState
                    >(
                      builder: (context, state) {
                        if (state.popularWorkoutPlans.isNotEmpty) {
                          return Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20.0,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          'Popular Plans',
                                          style: AppText.smallText.copyWith(
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.brandBlack,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Gap(8),
                              SizedBox(
                                height: 151,
                                child: ListView.separated(
                                  separatorBuilder: (context, index) => Gap(24),
                                  padding: EdgeInsets.symmetric(horizontal: 20),
                                  itemBuilder: (context, index) {
                                    final workoutPlan =
                                        state.popularWorkoutPlans[index];
                                    return WorkoutPlanCard(
                                      workoutPlanEntity: workoutPlan,
                                    );
                                  },
                                  itemCount: state.popularWorkoutPlans.length,
                                  scrollDirection: Axis.horizontal,
                                ),
                              ),

                              Gap(20),
                            ],
                          );
                        }

                        if (state.stateStatus == StateStatus.loading) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                height: 151,
                                child: Shimmer.fromColors(
                                  baseColor: Colors.grey[300]!,
                                  highlightColor: Colors.grey[100]!,
                                  child: ListView.separated(
                                    itemCount: 4,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 20,
                                    ),
                                    itemBuilder: (context, index) {
                                      return Container(
                                        width: 280,
                                        clipBehavior: Clip.antiAlias,
                                        height: 151,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(
                                            7,
                                          ),
                                        ),
                                      );
                                    },
                                    separatorBuilder:
                                        (context, index) => Gap(20),
                                  ),
                                ),
                              ),
                              Gap(20),
                            ],
                          );
                        }
                        return SizedBox.shrink();
                      },
                    ),

                    /// RECOMMENDED DIET PLAN SECTION
                    BlocBuilder<RecommendDietBloc, RecommendedDietBlocState>(
                      builder: (context, state) {
                        if (state.recommendedDietPlans.isNotEmpty) {
                          final recommendedDiets = state.recommendedDietPlans;
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20.0,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          'Recommended Diet Plans',
                                          style: AppText.smallText.copyWith(
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.brandBlack,
                                          ),
                                        ),
                                      ],
                                    ),
                                    InkWell(
                                      onTap: () {
                                        context
                                            .read<UserBottomNavigationBloc>()
                                            .onTap(context: context, index: 1);
                                      },
                                      child: Text(
                                        'View all',
                                        style: AppText.smallText.copyWith(
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.primaryColor,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Gap(8),
                              SizedBox(
                                height: 147,
                                child: ListView.separated(
                                  separatorBuilder: (context, index) => Gap(24),
                                  padding: EdgeInsets.symmetric(horizontal: 20),
                                  itemBuilder: (context, index) {
                                    final diet = recommendedDiets[index];
                                    return DietCard(dietPlanEntity: diet);
                                  },
                                  itemCount: recommendedDiets.take(4).length,
                                  scrollDirection: Axis.horizontal,
                                ),
                              ),
                              Gap(20),
                            ],
                          );
                        }
                        if (state.stateStatus == StateStatus.loading) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                height: 147,
                                child: Shimmer.fromColors(
                                  baseColor: Colors.grey[300]!,
                                  highlightColor: Colors.grey[100]!,
                                  child: ListView.separated(
                                    itemCount: 4,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 20,
                                    ),
                                    itemBuilder: (context, index) {
                                      return Container(
                                        width: 280,
                                        clipBehavior: Clip.antiAlias,

                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(
                                            7,
                                          ),
                                        ),
                                      );
                                    },
                                    separatorBuilder:
                                        (context, index) => Gap(20),
                                  ),
                                ),
                              ),
                              Gap(20),
                            ],
                          );
                        }
                        return SizedBox.shrink();
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
