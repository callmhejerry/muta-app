import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/diet/bloc/diet_plan_bloc/diet_plan_bloc.dart';
import 'package:muta_app/features/diet/bloc/diet_plan_bloc/diet_plan_bloc_state.dart';
import 'package:muta_app/features/diet/bloc/recommend_diet_bloc/recommend_diet_bloc.dart';
import 'package:muta_app/features/diet/bloc/recommend_diet_bloc/recommend_diet_bloc_state.dart';
import 'package:muta_app/features/diet/entities/diet_plan_entity.dart';
import 'package:muta_app/features/diet/presentation/widgets/diett_meal_plan_widget.dart';

class DietDetailsScreen extends StatefulWidget {
  static const name = 'diet-details';
  static const path = '/diet-details';
  const DietDetailsScreen({super.key});

  static goTo(BuildContext context, {required DietPlanEntity dietPlan}) {
    context.pushNamed(name, extra: dietPlan);
  }

  @override
  State<DietDetailsScreen> createState() => _DietDetailsScreenState();
}

class _DietDetailsScreenState extends State<DietDetailsScreen> {
  late final DietPlanBloc dietPlanBloc;
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    dietPlanBloc = context.read<DietPlanBloc>();
    _scrollController = ScrollController();
  }

  void _scrollDown() {
    _scrollController.animateTo(
      _scrollController.position.maxScrollExtent,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: AppConfig.userType == UserType.coach
          ? BlocBuilder<RecommendDietPlanBloc, RecommendDietBlocState>(
              builder: (context, state) {
                if (state.dietId == null || state.userId == null) {
                  return SizedBox.shrink();
                }

                return FloatingActionButton.extended(
                  onPressed: () {
                    context.read<RecommendDietPlanBloc>().recommendDietPlan();
                  },
                  backgroundColor: AppColors.primaryColor,
                  foregroundColor: Colors.white,
                  label: state.stateStatus == .loading
                      ? SpinKitFadingCircle(color: Colors.white, size: 30)
                      : Text(
                          "Recommend",
                          style: AppText.bodyBase.copyWith(
                            color: AppColors.brandWhite,
                          ),
                        ),
                );
              },
            )
          : null,
      body: BlocBuilder<DietPlanBloc, DietPlanBlocState>(
        builder: (context, state) {
          final diet = state.dietPlanEntity;
          return Stack(
            children: [
              Positioned.fill(
                child: CustomScrollView(
                  controller: _scrollController,
                  slivers: [
                    SliverToBoxAdapter(
                      child: SizedBox(
                        height: 257,
                        width: double.infinity,
                        child: Stack(
                          children: [
                            Positioned.fill(
                              left: 0,
                              right: 0,
                              child: diet.image != null
                                  ? CachedNetworkImage(
                                      imageUrl: diet.image!,
                                      fit: BoxFit.cover,
                                      placeholder: (context, url) =>
                                          Image.asset(
                                            'assets/images/food.jpg',
                                            fit: BoxFit.cover,
                                          ),
                                      errorWidget: (context, url, error) =>
                                          Image.asset(
                                            'assets/images/food.jpg',
                                            fit: BoxFit.cover,
                                          ),
                                    )
                                  : Image.asset(
                                      'assets/images/food.jpg',
                                      fit: BoxFit.cover,
                                    ),
                            ),
                            Positioned.fill(
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    end: Alignment.bottomCenter,
                                    begin: Alignment.topCenter,
                                    stops: [0, 0.9],
                                    colors: [
                                      Colors.white.withValues(alpha: 0),
                                      Colors.white,
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              top: 23,
                              left: 20,
                              right: 20,
                              child: SafeArea(
                                bottom: false,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        context.pop();
                                      },
                                      child: Icon(
                                        Icons.arrow_back,
                                        color: Colors.white,
                                      ),
                                    ),
                                    SvgPicture.asset(
                                      'assets/logo/app_logo.svg',
                                      colorFilter: ColorFilter.mode(
                                        Colors.white,
                                        BlendMode.srcIn,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 14,
                          children: [
                            Row(
                              spacing: 20,
                              children: [
                                Expanded(
                                  child: Column(
                                    spacing: 10,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        diet.planTitle,
                                        style: AppText.bodyLarge,
                                      ),
                                      if (state.status ==
                                              DietPlanStatus.started ||
                                          state.status ==
                                              DietPlanStatus.completed)
                                        Row(
                                          spacing: 4,
                                          children: [
                                            Icon(
                                              Icons.play_circle_outline_rounded,
                                              color: AppColors.neutrals,
                                              size: 16,
                                            ),

                                            Text(
                                              '${diet.days} days completed (${state.numberOfDaysCompleted}/${diet.days})',
                                              style: AppText.smallText.copyWith(
                                                color: AppColors.neutrals,
                                              ),
                                            ),
                                          ],
                                        ),
                                    ],
                                  ),
                                ),
                                if (AppConfig.userType == UserType.user)
                                  InkWell(
                                    onTap: () {
                                      if (state.status ==
                                          DietPlanStatus.notStarted) {
                                        _scrollDown();
                                        dietPlanBloc.startPlan();
                                      } else {
                                        dietPlanBloc.stopPlan(context: context);
                                      }
                                    },
                                    child: ClipOval(
                                      child: Container(
                                        height: 40,
                                        width: 40,
                                        decoration: BoxDecoration(
                                          color:
                                              state.status ==
                                                  DietPlanStatus.notStarted
                                              ? AppColors.primaryColor
                                              : Colors.red,
                                        ),
                                        child: Center(
                                          child: Icon(switch (state.status) {
                                            DietPlanStatus.completed =>
                                              Icons.replay,
                                            DietPlanStatus.notStarted =>
                                              Icons.play_arrow,
                                            DietPlanStatus.started =>
                                              Icons.stop,
                                          }, color: Colors.white),
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                            Text(
                              diet.planDescription,
                              style: AppText.smallText.copyWith(
                                fontWeight: FontWeight.normal,
                                color: AppColors.neutrals,
                              ),
                            ),
                            Divider(height: 24 + 24, color: Color(0xffD1D5DB)),
                          ],
                        ),
                      ),
                    ),

                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '${diet.days}-Day Meal Plan',
                              style: AppText.bodyLarge.copyWith(
                                color: AppColors.neutrals,
                              ),
                            ),
                            // Text.rich(
                            //   TextSpan(
                            //     children: [
                            //       TextSpan(text: '2', style: AppText.bodyBase),
                            //       TextSpan(
                            //         text: '/${diet.days}',
                            //         style: AppText.tinyText,
                            //       ),
                            //     ],
                            //   ),
                            // ),
                          ],
                        ),
                      ),
                    ),
                    SliverGap(16),
                    ...[
                      SliverList.separated(
                        itemBuilder: (context, index) {
                          final dayMeals = state
                              .mealPlans[state.currentWeekIndex]
                              .mealPlans[index];
                          return DayMealPlanWidget(
                            dailyMealBreakdownEntity: dayMeals,
                            date: dayMeals.date,
                          );
                        },
                        separatorBuilder: (context, index) => Gap(16),
                        itemCount: state
                            .mealPlans[state.currentWeekIndex]
                            .mealPlans
                            .length,
                      ),
                      SliverGap(30),
                      SliverToBoxAdapter(
                        child: Opacity(
                          opacity: state.status == DietPlanStatus.notStarted
                              ? .5
                              : 1,
                          child: Container(
                            height: 38,
                            padding: EdgeInsets.symmetric(horizontal: 16),
                            margin: EdgeInsets.symmetric(horizontal: 20),
                            decoration: BoxDecoration(
                              color: Color(0xffDCDCDC),
                              borderRadius: BorderRadius.circular(50),
                            ),
                            child: Row(
                              children: [
                                if (state.mealPlans.length > 1)
                                  InkWell(
                                    onTap: () {
                                      dietPlanBloc.previousWeek();
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.all(4),
                                      child: Icon(
                                        Icons.arrow_back_ios,
                                        size: 16,
                                        color: Colors.black45,
                                      ),
                                    ),
                                  ),
                                Spacer(),
                                Text(
                                  'Week ${state.currentWeekIndex + 1}',
                                  style: AppText.smallText.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black,
                                  ),
                                ),
                                Spacer(),
                                if (state.mealPlans.length > 1)
                                  InkWell(
                                    onTap: () {
                                      if (state.status !=
                                          DietPlanStatus.notStarted) {
                                        dietPlanBloc.nextWeek();
                                      }
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.all(4),
                                      child: Icon(
                                        Icons.arrow_forward_ios,
                                        size: 16,
                                        color: Colors.black45,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      SliverGap(16),
                      if (state.mealPlans.length > 1)
                        SliverToBoxAdapter(
                          child: Opacity(
                            opacity: state.status == DietPlanStatus.notStarted
                                ? .5
                                : 1,
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16),
                              child: Row(
                                spacing: 10,
                                children: List.generate(
                                  state.mealPlans.length,
                                  (index) {
                                    return Expanded(
                                      child: Container(
                                        height: 5,
                                        decoration: BoxDecoration(
                                          color: index == state.currentWeekIndex
                                              ? Color(0xff5BA4F8)
                                              : Color(0xffE5E7EB),
                                          borderRadius: BorderRadius.circular(
                                            50,
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      SliverGap(30),

                      if (AppConfig.userType == UserType.user)
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20),
                            child: AppPrimaryButton(
                              showLoading:
                                  state is DietPlanBlocStartingPlanState,
                              isDisabled:
                                  state.status == DietPlanStatus.completed,
                              onTap: () {
                                if (state.status == DietPlanStatus.notStarted) {
                                  dietPlanBloc.startPlan();
                                  return;
                                }

                                if (state.status == DietPlanStatus.started) {
                                  dietPlanBloc.stopPlan(context: context);
                                }
                              },
                              child: Text(switch (state.status) {
                                DietPlanStatus.completed => 'Completed',
                                DietPlanStatus.started => 'Stop Plan',
                                DietPlanStatus.notStarted => 'Start plan',
                              }, style: AppText.buttonText),
                            ),
                          ),
                        ),
                      SliverGap(30),
                    ],
                  ],
                ),
              ),
              if (state is DietPlanBlocLoadingState)
                Positioned.fill(
                  child: ModalBarrier(
                    dismissible: false,
                    color: Colors.black.withValues(alpha: .4),
                  ),
                ),
              if (state is DietPlanBlocLoadingState)
                Align(
                  alignment: Alignment.center,
                  child: SpinKitFadingCircle(
                    color: AppColors.primaryColor,
                    size: 25,
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
