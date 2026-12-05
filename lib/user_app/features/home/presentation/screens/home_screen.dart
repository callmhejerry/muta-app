import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:marquee/marquee.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/greeting.dart';
import 'package:muta_app/user_app/features/home/blocs/home_bloc/home_bloc.dart';
import 'package:muta_app/user_app/features/home/blocs/home_bloc/home_bloc_state.dart';
import 'package:muta_app/user_app/features/home/blocs/user_bottom_navigation_bloc/user_bottom_navigation_bloc.dart';

import 'package:muta_app/user_app/features/home/presentation/widgets/challenge_row.dart';
import 'package:muta_app/user_app/features/home/presentation/widgets/current_plan_card.dart';
import 'package:muta_app/user_app/features/diet/presentation/widgets/diet_card.dart';
import 'package:muta_app/user_app/features/home/presentation/widgets/health_nugget_card.dart';
import 'package:muta_app/shared_features/notification/bloc/notification_bloc.dart';
import 'package:muta_app/shared_features/notification/bloc/notification_bloc_state.dart';
import 'package:muta_app/user_app/features/workout_plans/presentation/widgets/workout_plan_card.dart';
import 'package:muta_app/user_app/features/home/presentation/widgets/quick_stat_card.dart';
import 'package:muta_app/user_app/features/user_profile/domain/repositories/user_repository.dart';
import 'package:muta_app/locator.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../../shared_features/notification/presentation/routes/user_notification_route.dart';
import '../../../user_profile/presentation/user_profile_route/user_profile_route.dart';
import '../../../workout_plans/presentation/routes/workout_route.dart';
import '../../blocs/quick_insights_cubit/quick_insights_cubit.dart';
import '../../data/repositories/quick_insights_repository.dart';
import '../widgets/coupon_balance_widget.dart';
import '../widgets/quick_insights_section.dart';
import '../widgets/steps_card.dart';
import '../../../my_coaches/presentation/my_coaches_screen.dart';
import '../../../subscription/bloc/manage_subcription_bloc/manage_subcription_bloc.dart';
import '../../../subscription/bloc/manage_subcription_bloc/manage_subscription_bloc_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      lazy: false,
      create: (_) =>
          QuickInsightsCubit(() => QuickInsightsRepository(sl()).load())
            ..load(),
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatefulWidget {
  const _HomeView();

  @override
  State<_HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<_HomeView> {
  late final HomeBloc bloc;
  @override
  void initState() {
    super.initState();
    bloc = context.read<HomeBloc>();
    bloc.loadHomeScreen();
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
                initialData: sl<IUserRepository>().user,
                stream: sl<IUserRepository>().userStream,
                builder: (context, asyncSnapshot) {
                  final user = asyncSnapshot.data;
                  return Row(
                    children: [
                      InkWell(
                        onTap: () {
                          const UserProfileRoute().push(context);
                        },
                        child: ClipOval(
                          child: Container(
                            height: 36,
                            width: 36,
                            color: AppColors.primaryColor,
                            child: user?.image?.imageUrl != null
                                ? CachedNetworkImage(
                                    imageUrl: user!.image!.imageUrl!,
                                    fit: .cover,
                                  )
                                : null,
                          ),
                        ),
                      ),
                      Gap(10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "${getGreeting()}, ${user?.firstName ?? ''}",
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

                      // #10: Premium users get a direct "My Coaches" button
                      BlocBuilder<
                        ManageSubcriptionBloc,
                        ManageSubscriptionBlocState
                      >(
                        builder: (context, subState) {
                          if (subState.activeSubscriptionPlanEntity == null) {
                            return const SizedBox.shrink();
                          }
                          return Padding(
                            padding: const EdgeInsets.only(left: 12),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(50),
                              onTap: () => openMyCoaches(context),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.primaryColor10,
                                  borderRadius: BorderRadius.circular(50),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Icons.sports_gymnastics,
                                      size: 16,
                                      color: AppColors.primaryColor,
                                    ),
                                    const Gap(4),
                                    Text(
                                      'Coach',
                                      style: AppText.tinyText.copyWith(
                                        color: AppColors.primaryColor,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      Gap(20),
                      InkWell(
                        onTap: () {
                          const UserNotificationRoute().push(context);
                        },
                        child:
                            BlocBuilder<
                              NotificationBloc,
                              NotificationBlocState
                            >(
                              builder: (context, state) {
                                return Badge.count(
                                  count: state.unreadNotificationCount ?? 0,
                                  isLabelVisible:
                                      state.unreadNotificationCount != null &&
                                      state.unreadNotificationCount! != 0,
                                  child: Icon(
                                    Icons.notifications_outlined,
                                    color: Color(0xff777777),
                                    size: 24,
                                  ),
                                );
                              },
                            ),
                      ),
                    ],
                  );
                },
              ),
            ),
            Expanded(
              child: BlocBuilder<HomeBloc, HomeBlocState>(
                builder: (context, state) {
                  if (state.stateStatus == StateStatus.error) {
                    return Column(
                      spacing: 10,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          state.errorMessage ??
                              "Something went wrong please try again",
                        ),
                        FilledButton(
                          onPressed: () {
                            bloc.loadHomeScreen();
                          },
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColors.primaryColor,
                          ),
                          child: Text("Try again"),
                        ),
                      ],
                    );
                  }

                  return RefreshIndicator(
                    onRefresh: () async {
                      await Future.wait([
                        context.read<QuickInsightsCubit>().load(),
                        bloc.loadHomeScreen(),
                      ]);
                    },
                    child: ListView(
                      children: [
                        if (state.couponBalance != null) ...[
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20.0,
                            ),
                            child: CouponBalanceWidget(
                              balance: state.couponBalance!.balance,
                              onRefresh: () {
                                bloc.loadHomeScreen();
                              },
                            ),
                          ),
                          Gap(21),
                        ],

                        // #34: step count lives in the Daily Nuggets slot
                        const StepsCard(),
                        if (state.healthNugget != null)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 20.0),
                            child: HealthNuggetCard(
                              healthNuggetEntity: state.healthNugget!,
                            ),
                          )
                        else
                          SizedBox.shrink(),

                        Padding(
                          padding: const EdgeInsets.only(
                            left: 20.0,
                            right: 20,
                            bottom: 20,
                          ),
                          child: ChallengeRow(
                            dailyChallenge: state.dailyChallengeEntity,
                            weeklyChallenge: state.weeklyChallengeEntity,
                          ),
                        ),

                        if (state.ongoingWorkoutplan != null &&
                            state.ongoingWorkoutplan!.isNotEmpty) ...[
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20.0,
                                ),
                                child: Text(
                                  "Continue Plan",
                                  style: AppText.bodyBase.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              Gap(8),
                              SizedBox(
                                height: 107,
                                child: ListView.separated(
                                  scrollDirection: Axis.horizontal,
                                  itemCount: state.ongoingWorkoutplan!.length,
                                  itemBuilder: (context, index) {
                                    var plan = state.ongoingWorkoutplan![index];

                                    return CurrentPlanCard(
                                      title: plan.workoutPlanEntity.title,
                                      image: plan.workoutPlanEntity.image,
                                      progress:
                                          plan.daysCompleted /
                                          plan.progress.length,

                                      subTitle:
                                          '${plan.daysCompleted} days completed (${plan.daysCompleted}/${plan.progress.length})',

                                      onTap: () {
                                        WorkoutDetailsRoute(
                                          $extra: plan.workoutPlanEntity,
                                        ).push(context);
                                      },
                                    );
                                  },
                                  separatorBuilder: (context, index) {
                                    return Gap(16);
                                  },
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 20.0,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Gap(20),
                        ],

                        if (state.bmiData != null || state.sleepLogs != null)
                          Column(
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
                                    Expanded(
                                      child: Text(
                                        'Quick Stats (Last 7 days)',
                                        style: AppText.smallText.copyWith(
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.brandBlack,
                                        ),
                                      ),
                                    ),
                                    InkWell(
                                      onTap: () {
                                        const AnalysisRoute().push(context);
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
                                child: QuickStatCard(
                                  bmiData: state.bmiData,
                                  sleepLogs: state.sleepLogs,
                                ),
                              ),
                              Gap(12),
                              // #7: what to do next, based on the stats
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20.0,
                                ),
                                child: const QuickInsightsSection(),
                              ),
                              Gap(20),
                            ],
                          ),

                        if (state.stateStatus == StateStatus.loading &&
                            (state.bmiData == null && state.sleepLogs == null))
                          Padding(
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
                          ),

                        /// RECOMMENDED WORKOUT PLANS SECTION
                        if (state.recommendedWorkoutPlan != null &&
                            state.recommendedWorkoutPlan!.isNotEmpty)
                          Column(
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
                                        state.recommendedWorkoutPlan![index];
                                    return WorkoutPlanCard(
                                      workoutPlanEntity: workoutPlan,
                                    );
                                  },
                                  itemCount:
                                      state.recommendedWorkoutPlan!.length,
                                  scrollDirection: Axis.horizontal,
                                ),
                              ),
                              Gap(20),
                            ],
                          )
                        else if (state.stateStatus == StateStatus.loading &&
                            state.recommendedWorkoutPlan == null)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                height: 151,
                                child: Shimmer.fromColors(
                                  baseColor: Colors.grey[300]!,
                                  highlightColor: Colors.grey[100]!,
                                  child: ListView.separated(
                                    itemCount: 4,
                                    scrollDirection: .horizontal,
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
                                    separatorBuilder: (context, index) =>
                                        Gap(20),
                                  ),
                                ),
                              ),
                              Gap(20),
                            ],
                          ),

                        /// POPULAR WORKOUT PLANS SECTION
                        if (state.popularWorkoutPlan != null &&
                            state.popularWorkoutPlan!.isNotEmpty)
                          Column(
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
                                        state.popularWorkoutPlan![index];
                                    return WorkoutPlanCard(
                                      workoutPlanEntity: workoutPlan,
                                    );
                                  },
                                  itemCount: state.popularWorkoutPlan!.length,
                                  scrollDirection: Axis.horizontal,
                                ),
                              ),

                              Gap(20),
                            ],
                          )
                        else if (state.stateStatus == StateStatus.loading &&
                            state.popularWorkoutPlan == null)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                height: 151,
                                child: Shimmer.fromColors(
                                  baseColor: Colors.grey[300]!,
                                  highlightColor: Colors.grey[100]!,
                                  child: ListView.separated(
                                    scrollDirection: .horizontal,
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
                                    separatorBuilder: (context, index) =>
                                        Gap(20),
                                  ),
                                ),
                              ),
                              Gap(20),
                            ],
                          ),

                        /// RECOMMENDED DIET PLAN SECTION
                        if (state.recommendedDietPlan != null &&
                            state.recommendedDietPlan!.isNotEmpty)
                          Column(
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
                                    final diet =
                                        state.recommendedDietPlan![index];
                                    return DietCard(dietPlanEntity: diet);
                                  },
                                  itemCount: state.recommendedDietPlan!
                                      .take(4)
                                      .length,
                                  scrollDirection: Axis.horizontal,
                                ),
                              ),
                              Gap(20),
                            ],
                          )
                        else if (state.stateStatus == StateStatus.loading &&
                            state.recommendedDietPlan == null)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                height: 147,
                                child: Shimmer.fromColors(
                                  baseColor: Colors.grey[300]!,
                                  highlightColor: Colors.grey[100]!,
                                  child: ListView.separated(
                                    itemCount: 4,
                                    scrollDirection: .horizontal,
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
                                    separatorBuilder: (context, index) =>
                                        Gap(20),
                                  ),
                                ),
                              ),
                              Gap(20),
                            ],
                          ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
