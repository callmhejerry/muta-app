import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/enums/sort_order.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/search_input_decoration.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/widgets/custom_popup_menu.dart';
import 'package:muta_app/core/widgets/error_screen.dart';
import 'package:muta_app/features/diet/bloc/diet_plan_bloc/diet_plan_bloc_state.dart';
import 'package:muta_app/features/diet/bloc/diet_screen_bloc/diet_screen_bloc.dart';
import 'package:muta_app/features/diet/bloc/diet_screen_bloc/diet_screen_state.dart';
import 'package:muta_app/features/diet/presentation/screens/diet_category_screen.dart';
import 'package:muta_app/features/diet/presentation/screens/diet_details_screen.dart';
import 'package:muta_app/features/diet/presentation/widgets/diet_category_pop_up.dart';
import 'package:muta_app/features/diet/presentation/widgets/sort_diet_popup_menu.dart';
import 'package:muta_app/features/diet/presentation/widgets/diet_card.dart';
import 'package:muta_app/features/home/presentation/widgets/current_plan_card.dart';

class DietScreen extends StatefulWidget {
  static const name = 'diet-screen';
  static const path = '/diet-screen';
  const DietScreen({super.key});

  @override
  State<DietScreen> createState() => _DietScreenState();
}

class _DietScreenState extends State<DietScreen> {
  late final DietScreenBloc dietScreenBloc;
  late final TextEditingController searchController;

  @override
  void initState() {
    super.initState();
    searchController = TextEditingController();
    dietScreenBloc = context.read<DietScreenBloc>();
    dietScreenBloc.loadDietScreen();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sortPopupMenuController = CustomPopupMenuController();

    CustomPopupMenuController categoryPopupMenuController =
        CustomPopupMenuController();

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Row(
                children: [
                  Text('Diet Plans', style: AppText.bodyLarge),
                  Spacer(),
                  BlocBuilder<DietScreenBloc, DietScreenBlocState>(
                    builder: (context, state) {
                      if (state is DietScreenStateLoadedState) {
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
                          content: SortDietPopupMenu(
                            ratingAsc: () {
                              dietScreenBloc.sortByRating(SortOrder.asc);
                              sortPopupMenuController.removeOverlay();
                            },
                            ratingDes: () {
                              dietScreenBloc.sortByRating(SortOrder.des);
                              sortPopupMenuController.removeOverlay();
                            },
                            usersAsc: () {
                              dietScreenBloc.sortByNumberOfUser(SortOrder.asc);
                              sortPopupMenuController.removeOverlay();
                            },
                            usersDes: () {
                              dietScreenBloc.sortByNumberOfUser(SortOrder.des);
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
              child: BlocBuilder<DietScreenBloc, DietScreenBlocState>(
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
                              dietScreenBloc.searchForADietPlanByName(
                                name: value,
                              );
                            },
                            decoration: searchInputDecoration(
                              hintText: 'Search diet plans',
                              suffixIcon:
                                  state is DietScreenSearchState
                                      ? IconButton(
                                        icon: Icon(Icons.clear),
                                        onPressed: () {
                                          searchController.clear();
                                          dietScreenBloc.clearSearchResult();
                                        },
                                      )
                                      : null,
                            ),
                          ),
                        ),
                      ),
                      SliverGap(20),
                      if (state is DietScreenSearchState) ...[
                        switch (state.state) {
                          StateStatus.loading => SliverFillRemaining(
                            child: Center(
                              child: SpinKitFadingCircle(
                                size: 24,
                                color: AppColors.primaryColor,
                              ),
                            ),
                          ),
                          StateStatus.success => SliverList.separated(
                            itemBuilder: (context, index) {
                              return DietCard(
                                dietPlanEntity: state.searchResults[index],
                              );
                            },
                            separatorBuilder: (context, index) => Gap(20),
                            itemCount: state.searchResults.length,
                          ),
                          StateStatus.empty => SliverFillRemaining(
                            child: Center(
                              child: Text(
                                'No results found for "${state.searchQuery}"',
                                textAlign: TextAlign.center,
                                style: AppText.bodyBase.copyWith(
                                  color: Colors.grey,
                                ),
                              ),
                            ),
                          ),
                          StateStatus.error => SliverFillRemaining(
                            child: Center(
                              child: Text(
                                'An error occurred while searching for\n"${state.searchQuery}"',
                                textAlign: TextAlign.center,
                                style: AppText.bodyBase.copyWith(
                                  color: Colors.red,
                                ),
                              ),
                            ),
                          ),
                          _ => SliverToBoxAdapter(),
                        },
                      ],

                      if (state is DietScreenStateLoadedState) ...[
                        if (state.onGoingDietPlans.isNotEmpty)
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
                                        final dietPlanEntity =
                                            state.onGoingDietPlans[index];
                                        return CurrentPlanCard(
                                          image: '',
                                          subTitle: '5 days completed (5/30)',
                                          title: dietPlanEntity.planTitle,
                                          onTap: () {
                                            DietDetailsScreen.goTo(
                                              context,
                                              dietPlan: dietPlanEntity,
                                            );
                                          },
                                        );
                                      },
                                      separatorBuilder:
                                          (context, index) => Gap(10),
                                      itemCount: state.onGoingDietPlans.length,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        SliverGap(20),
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
                          padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
                          sliver: SliverGrid.builder(
                            itemCount: state.categories.length,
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
                                  DietCategoryScreen.goTo(
                                    context,
                                    categoryName: category.title,
                                    categoryId: category.id,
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
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20),
                            child: Row(
                              spacing: 2,
                              children: [
                                CustomPopupMenu(
                                  popupMenuController:
                                      categoryPopupMenuController,
                                  relativePosition: Offset(
                                    20,
                                    35,
                                  ), // Fixed position
                                  width: 198,
                                  height: 209,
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
                                  content: DietCategoryPopUp(
                                    categories: state.dietCategory,
                                    selectedIndex: state.selectedCategoryIndex,
                                    hidePopup: () {
                                      categoryPopupMenuController
                                          .removeOverlay();
                                    },
                                  ),
                                  child: Row(
                                    spacing: 2,
                                    children: [
                                      Text(
                                        state.dietCategory[state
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
                                  ),
                                  message:
                                      'The selection of these diet plans are based on the goals you provided when you signed up, and your fitness level.',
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
                            itemCount: state.dietPlans.length,
                            itemBuilder: (context, index) {
                              final diet = state.dietPlans[index];
                              return SizedBox(
                                height: 147,
                                child: DietCard(dietPlanEntity: diet),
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

                      if (state is DietScreenStateErrorState) ...[
                        SliverFillRemaining(
                          child: ErrorScreen(
                            onRetry: () {
                              dietScreenBloc.loadDietScreen();
                            },
                            errorMessage: state.errorMessage,
                            showBackButton: false,
                            showHomeButton: false,
                          ),
                        ),
                      ],

                      if (state is DietPlanBlocLoadingState) ...[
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

  Widget getLoadMoreWidget(DietScreenStateLoadedState state) {
    if (state.hasMore && state.state != StateStatus.loading) {
      return AppSecondaryButton(
        height: 41,
        width: 102,
        onTap: () {
          dietScreenBloc.loadMore();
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

    if (state.state == StateStatus.loading && state.dietPlans.isNotEmpty) {
      return SpinKitFadingCircle(size: 24, color: AppColors.primaryColor);
    }
    return SizedBox.shrink();
  }
}
