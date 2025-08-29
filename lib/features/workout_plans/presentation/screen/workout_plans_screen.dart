import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/enums/sort_order.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/search_input_decoration.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/widgets/custom_popup_menu.dart';
import 'package:muta_app/core/widgets/error_screen.dart';

import 'package:muta_app/features/forum/presentation/widgets/sort_popup_menu.dart';
import 'package:muta_app/features/home/presentation/widgets/current_plan_card.dart';
import 'package:muta_app/features/workout_plans/bloc/workout_screen_bloc/workout_screen_bloc.dart';
import 'package:muta_app/features/workout_plans/bloc/workout_screen_bloc/workout_screen_bloc_state.dart';
import 'package:muta_app/features/workout_plans/entities/workout_plan_entity.dart';
import 'package:muta_app/features/workout_plans/presentation/screen/workout_category_screen.dart';
import 'package:muta_app/features/workout_plans/presentation/screen/workout_details_screen.dart';
import 'package:muta_app/features/workout_plans/presentation/screen/workout_search_screen_state.dart';
import 'package:muta_app/features/workout_plans/presentation/widgets/sort_workout_plan_popup_menu.dart';
import 'package:muta_app/features/workout_plans/presentation/widgets/workout_category_popup.dart';
import 'package:muta_app/features/workout_plans/presentation/widgets/workout_plan_card.dart';

class WorkoutPlansScreen extends StatefulWidget {
  static const name = 'workout-plan';
  static const path = '/workout-plan';
  const WorkoutPlansScreen({super.key});

  @override
  State<WorkoutPlansScreen> createState() => _WorkoutPlansScreenState();
}

class _WorkoutPlansScreenState extends State<WorkoutPlansScreen> {
  final sortPopupMenuController = CustomPopupMenuController();
  final workoutCategoryPopupMenuController = CustomPopupMenuController();

  late final WorkoutScreenBloc workoutScreenBloc;
  late final TextEditingController searchController;

  @override
  void initState() {
    super.initState();
    searchController = TextEditingController();
    workoutScreenBloc = context.read<WorkoutScreenBloc>();

    workoutScreenBloc.loadWorkoutScreen();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Row(
                children: [
                  Text('Workout Plans', style: AppText.bodyLarge),
                  Spacer(),
                  BlocBuilder<WorkoutScreenBloc, WorkoutScreenBlocState>(
                    builder: (context, state) {
                      if (state is WorkoutScreenStateLoadedState) {
                        return CustomPopupMenu(
                          popupMenuController: sortPopupMenuController,
                          relativePosition: Offset(-150, 35), // Fixed position
                          width: 176,
                          height: 275,
                          backgroundColor: Colors.white,
                          borderRadius: 7,
                          border: Border.all(color: Color(0xffD1D5DB)),
                          boxShadow: [
                            BoxShadow(
                              offset: Offset(0, 4),
                              color: Colors.black.withValues(alpha: .16),
                              blurRadius: 4,
                            ),
                          ],
                          content: SortWorkoutPlanPopupMenu(
                            ratingAsc: () {
                              workoutScreenBloc.sortByRating(SortOrder.asc);
                              sortPopupMenuController.removeOverlay();
                            },
                            ratingDes: () {
                              workoutScreenBloc.sortByRating(SortOrder.des);
                              sortPopupMenuController.removeOverlay();
                            },
                            usersAsc: () {
                              workoutScreenBloc.sortByNumberOfUser(
                                SortOrder.asc,
                              );
                              sortPopupMenuController.removeOverlay();
                            },
                            usersDes: () {
                              workoutScreenBloc.sortByNumberOfUser(
                                SortOrder.des,
                              );
                              sortPopupMenuController.removeOverlay();
                            },
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(4.0),
                            child: SvgPicture.asset('assets/svgs/sort.svg'),
                          ),
                        );
                      }

                      return SizedBox.shrink();
                    },
                  ),
                ],
              ),
            ),
            Expanded(
              child: BlocBuilder<WorkoutScreenBloc, WorkoutScreenBlocState>(
                builder: (context, state) {
                  return CustomScrollView(
                    slivers: [
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20),
                          child: TextField(
                            controller: searchController,
                            textInputAction: TextInputAction.search,
                            onSubmitted: (value) {
                              workoutScreenBloc.searchForAWorkoutPlanByName(
                                name: value,
                              );
                            },
                            decoration: searchInputDecoration(
                              hintText: 'Search workout plans',
                              suffixIcon:
                                  state is WorkoutScreenSearchState
                                      ? IconButton(
                                        icon: Icon(Icons.clear),
                                        onPressed: () {
                                          searchController.clear();
                                          workoutScreenBloc.clearSearchResult();
                                        },
                                      )
                                      : null,
                            ),
                          ),
                        ),
                      ),
                      SliverGap(20),
                      if (state is WorkoutScreenSearchState)
                        WorkoutSearchScreenState(
                          state: state,
                          dietScreenBloc: workoutScreenBloc,
                          searchController: searchController,
                        ),

                      if (state is WorkoutScreenStateLoadedState) ...[
                        if (state.onGoingWorkoutPlans.isNotEmpty)
                          SliverToBoxAdapter(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20.0,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                spacing: 8,
                                children: [
                                  Text(
                                    "Continue Plan",
                                    style: AppText.bodyBase.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(
                                    height: 107,
                                    child: ListView.separated(
                                      scrollDirection: Axis.horizontal,
                                      itemBuilder: (context, index) {
                                        final workoutPlanEntity =
                                            state.onGoingWorkoutPlans[index];
                                        final numberOfDays = 10;

                                        return CurrentPlanCard(
                                          image: '',
                                          subTitle:
                                              '5 days completed (5/$numberOfDays)',
                                          title: workoutPlanEntity.title,
                                          onTap: () {
                                            context.pushNamed(
                                              WorkoutDetailsScreen.name,
                                              extra: WorkoutPlanEntity.sample,
                                            );
                                          },
                                        );
                                      },
                                      separatorBuilder:
                                          (context, index) => Gap(10),
                                      itemCount:
                                          state.onGoingWorkoutPlans.length,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                        SliverGap(20),

                        if (state.categories.isNotEmpty) ...[
                          SliverToBoxAdapter(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20.0,
                              ),
                              child: Text(
                                'Categories',
                                style: AppText.smallText.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                          SliverGap(8),
                          SliverPadding(
                            padding: EdgeInsetsGeometry.symmetric(
                              horizontal: 20,
                            ),
                            sliver: SliverGrid.builder(
                              itemCount: 6,
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    crossAxisSpacing: 16,
                                    mainAxisExtent: 39,
                                    mainAxisSpacing: 13,
                                  ),
                              itemBuilder: (context, index) {
                                final category = state.categories[index];
                                return InkWell(
                                  onTap: () {
                                    WorkoutCategoryScreen.goTo(
                                      context,
                                      categoryName: category.title,
                                    );
                                  },
                                  child: Container(
                                    height: 39,
                                    decoration: BoxDecoration(
                                      color: Color(0xffE5E7F3),
                                      borderRadius: BorderRadius.circular(7),
                                      border: Border.all(
                                        color: Color(0xffD1D5DB),
                                      ),
                                    ),
                                    alignment: Alignment.center,
                                    padding: EdgeInsets.symmetric(vertical: 11),
                                    child: FittedBox(
                                      child: Text(
                                        category.title,
                                        style: AppText.tinyText,
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          SliverGap(20),
                        ],

                        SliverToBoxAdapter(
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20),
                            child: Row(
                              spacing: 2,
                              children: [
                                CustomPopupMenu(
                                  popupMenuController:
                                      workoutCategoryPopupMenuController,
                                  relativePosition: Offset(
                                    20,
                                    35,
                                  ), // Fixed position
                                  width: 198,
                                  height: 209 - 17,
                                  backgroundColor: Colors.white,
                                  borderRadius: 7,
                                  border: Border.all(color: Color(0xffD1D5DB)),
                                  boxShadow: [
                                    BoxShadow(
                                      offset: Offset(0, 4),
                                      color: Colors.black.withValues(
                                        alpha: .16,
                                      ),
                                      blurRadius: 4,
                                    ),
                                  ],
                                  content: WorkoutCategoryPopup(
                                    categories: state.workoutCategory,
                                    selectedIndex: state.selectedCategoryIndex,
                                    hidePopup: () {
                                      workoutCategoryPopupMenuController
                                          .removeOverlay();
                                    },
                                  ),
                                  child: Row(
                                    spacing: 2,
                                    children: [
                                      Text(
                                        state.workoutCategory[state
                                            .selectedCategoryIndex],
                                        style: AppText.smallText.copyWith(
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      Icon(Icons.keyboard_arrow_down),
                                    ],
                                  ),
                                ),
                                Tooltip(
                                  triggerMode: TooltipTriggerMode.tap,
                                  margin: EdgeInsets.symmetric(horizontal: 50),
                                  verticalOffset: 30,
                                  preferBelow: true,
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 10,
                                  ),
                                  waitDuration: Duration(milliseconds: 3500),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(7),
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
                                    fontFamily: 'AlbertSans',
                                  ),

                                  message:
                                      'The selection of these workout plans are based on the goals you provided when you signed up, and your fitness level.',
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
                          ),
                        ),
                        SliverGap(8),
                        SliverPadding(
                          padding: EdgeInsets.symmetric(horizontal: 20),
                          sliver: SliverList.separated(
                            itemCount: state.workoutPlans.length,
                            itemBuilder: (context, index) {
                              final workoutPlans = state.workoutPlans[index];
                              return SizedBox(
                                height: 147,
                                child: WorkoutPlanCard(
                                  workoutPlanEntity: workoutPlans,
                                ),
                              );
                            },
                            separatorBuilder: (context, index) => Gap(20),
                          ),
                        ),
                        SliverGap(20),
                        SliverToBoxAdapter(
                          child: Center(child: getLoadMoreWidget(state)),
                        ),
                        SliverGap(20),
                      ],

                      if (state is WorkoutScreenStateErrorState) ...[
                        SliverFillRemaining(
                          child: ErrorScreen(
                            onRetry: () {
                              workoutScreenBloc.loadWorkoutScreen();
                            },
                            errorMessage: state.errorMessage,
                            showBackButton: false,
                            showHomeButton: false,
                          ),
                        ),
                      ],

                      if (state is WorkoutScreenStateLoadingState) ...[
                        SliverFillRemaining(
                          child: Center(
                            child: SpinKitFadingCircle(
                              color: AppColors.primaryColor,
                              size: 25,
                            ),
                          ),
                        ),
                      ],
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget getLoadMoreWidget(WorkoutScreenStateLoadedState state) {
    if (state.hasMore && state.state != StateStatus.loading) {
      return AppSecondaryButton(
        height: 41,
        width: 102,
        onTap: () {
          workoutScreenBloc.loadMore();
        },
        child: Text(
          'Load more',
          style: TextStyle(
            fontSize: 14,
            color: AppColors.primaryColor,
            fontWeight: FontWeight.w600,
          ),
        ),
      );
    }

    if (state.state == StateStatus.loading && state.workoutPlans.isNotEmpty) {
      return SpinKitFadingCircle(size: 24, color: AppColors.primaryColor);
    }
    return SizedBox.shrink();
  }
}
