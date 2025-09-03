import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/enums/sort_order.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/load_wrappers.dart';
import 'package:muta_app/core/utils/search_input_decoration.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/widgets/custom_popup_menu.dart';
import 'package:muta_app/core/widgets/error_screen.dart';

import 'package:muta_app/features/workout_plans/bloc/workout_screen_bloc/workout_screen_bloc.dart';
import 'package:muta_app/features/workout_plans/bloc/workout_screen_bloc/workout_screen_state.dart';
import 'package:muta_app/features/workout_plans/entities/workout_plan_entity.dart';
import 'package:muta_app/features/workout_plans/presentation/screen/workout_search_screen_state.dart';
import 'package:muta_app/features/workout_plans/presentation/widgets/ongoing_workout_plan_section.dart';
import 'package:muta_app/features/workout_plans/presentation/widgets/sort_workout_plan_popup_menu.dart';
import 'package:muta_app/features/workout_plans/presentation/widgets/workout_category_popup.dart';
import 'package:muta_app/features/workout_plans/presentation/widgets/workout_plan_categories_section.dart';
import 'package:muta_app/features/workout_plans/presentation/widgets/workout_plan_section.dart';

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
                      if (state.mode is BrowseMode &&
                          (state.mode as BrowseMode)
                                  .feeds[(state.mode as BrowseMode).currentKey]
                                  ?.items
                                  .isNotEmpty ==
                              true) {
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
                  return RefreshIndicator.adaptive(
                    color: AppColors.primaryColor,
                    strokeWidth: 2,
                    onRefresh: () async {
                      await workoutScreenBloc.loadWorkoutScreen();
                    },
                    child: CustomScrollView(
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
                                    state.mode is SearchMode
                                        ? IconButton(
                                          icon: Icon(Icons.clear),
                                          onPressed: () {
                                            searchController.clear();
                                            workoutScreenBloc
                                                .clearSearchResult();
                                          },
                                        )
                                        : null,
                              ),
                            ),
                          ),
                        ),
                        SliverGap(20),
                        if (state.mode is SearchMode)
                          WorkoutSearchScreenState(
                            state: state.mode as SearchMode,
                            workoutScreenBloc: workoutScreenBloc,
                            searchController: searchController,
                          ),

                        if (state.mode is BrowseMode) ...[
                          OngoingWorkoutPlanSecion(),

                          SliverGap(20),

                          WorkoutPlansCategoriesSection(),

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
                                    border: Border.all(
                                      color: Color(0xffD1D5DB),
                                    ),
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
                                      categories: WorkoutFeedKind.values,
                                      selectedCategory:
                                          state.lastBrowse.currentKey.kind
                                              as WorkoutFeedKind,
                                      hidePopup: () {
                                        workoutCategoryPopupMenuController
                                            .removeOverlay();
                                      },
                                    ),
                                    child: Row(
                                      spacing: 2,
                                      children: [
                                        Text(
                                          (state.lastBrowse.currentKey.kind
                                                  as WorkoutFeedKind)
                                              .name,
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
                                    margin: EdgeInsets.symmetric(
                                      horizontal: 50,
                                    ),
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
                          WorkoutPlanSection(),
                          SliverGap(20),
                          SliverToBoxAdapter(
                            child: Center(child: getLoadMoreWidget(state)),
                          ),
                          SliverGap(20),
                        ],

                        if (state.ongoing.status == StateStatus.error &&
                            state.categories.status == StateStatus.error) ...[
                          SliverFillRemaining(
                            child: ErrorScreen(
                              onRetry: () {
                                workoutScreenBloc.loadWorkoutScreen();
                              },
                              errorMessage:
                                  state.ongoing.errorMessage ??
                                  state.categories.errorMessage ??
                                  'Something went wrong',
                              showBackButton: false,
                              showHomeButton: false,
                            ),
                          ),
                        ],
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

  Widget getLoadMoreWidget(WorkoutScreenBlocState state) {
    final browse = state.mode as BrowseMode;
    final key = browse.currentKey;
    final cache = browse.feeds[key] ?? const PagingCache<WorkoutPlanEntity>();
    if (cache.hasMore &&
        cache.status != StateStatus.loading &&
        cache.items.isNotEmpty) {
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

    if (cache.status == StateStatus.loading && cache.items.isNotEmpty) {
      return SpinKitFadingCircle(size: 24, color: AppColors.primaryColor);
    }
    return SizedBox.shrink();
  }
}
