import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/enums/sort_order.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/utils/search_input_decoration.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/widgets/custom_popup_menu.dart';
import 'package:muta_app/features/diet/bloc/diet_category_bloc/diet_category_bloc.dart';
import 'package:muta_app/features/diet/bloc/diet_category_bloc/diet_category_bloc_state.dart';
import 'package:muta_app/features/diet/presentation/widgets/sort_diet_popup_menu.dart';
import 'package:muta_app/features/diet/presentation/widgets/diet_card.dart';

class DietCategoryScreen extends StatefulWidget {
  static const name = 'diet-category';
  static const path = '/diet-category';

  final String categoryName;
  final String categoryId;
  const DietCategoryScreen({
    super.key,
    required this.categoryName,
    required this.categoryId,
  });

  static goTo(
    BuildContext context, {
    required String categoryName,
    required String categoryId,
  }) {
    context.pushNamed(
      name,
      queryParameters: {'categoryName': categoryName, 'categoryId': categoryId},
    );
  }

  @override
  State<DietCategoryScreen> createState() => _DietCategoryScreenState();
}

class _DietCategoryScreenState extends State<DietCategoryScreen> {
  late final DietCategoryBloc dietCategoryBloc;
  late final TextEditingController searchController;

  @override
  void initState() {
    super.initState();
    searchController = TextEditingController();
    dietCategoryBloc = context.read<DietCategoryBloc>();
    dietCategoryBloc.getDietsByCategory(
      category: widget.categoryName,
      categoryId: widget.categoryId,
    );
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sortPopupMenuController = CustomPopupMenuController();
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: Icon(Icons.arrow_back),
        ),
        title: Text(widget.categoryName),
        actions: [
          BlocBuilder<DietCategoryBloc, DietCategoryBlocState>(
            builder: (context, state) {
              if (state.dietPlans.isEmpty) return SizedBox();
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
                    dietCategoryBloc.sortDietByRating(SortOrder.asc);
                    sortPopupMenuController.removeOverlay();
                  },
                  ratingDes: () {
                    dietCategoryBloc.sortDietByRating(SortOrder.des);
                    sortPopupMenuController.removeOverlay();
                  },
                  usersAsc: () {
                    dietCategoryBloc.sortDietByUsers(SortOrder.asc);
                    sortPopupMenuController.removeOverlay();
                  },
                  usersDes: () {
                    dietCategoryBloc.sortDietByUsers(SortOrder.des);
                    sortPopupMenuController.removeOverlay();
                  },
                ),
                child: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: SvgPicture.asset('assets/svgs/sort.svg'),
                ),
              );
            },
          ),
          Gap(20),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              TextField(
                decoration: searchInputDecoration(
                  hintText: 'Search meal',
                  suffixIcon:
                      BlocBuilder<DietCategoryBloc, DietCategoryBlocState>(
                        builder: (context, state) {
                          if (state.inSearchState) {
                            return IconButton(
                              onPressed: () {
                                searchController.clear();
                                dietCategoryBloc.clearSearch();
                              },
                              icon: Icon(Icons.clear),
                            );
                          }
                          return SizedBox();
                        },
                      ),
                ),
                textInputAction: TextInputAction.search,
                controller: searchController,
                onSubmitted: (value) {
                  dietCategoryBloc.searchForMeal(mealName: value);
                },
              ),
              Gap(20),
              Expanded(
                child: BlocBuilder<DietCategoryBloc, DietCategoryBlocState>(
                  builder: (context, state) {
                    if (state.inSearchState) {
                      return CustomScrollView(
                        slivers: [
                          if (state.searchResults.isNotEmpty) ...[
                            SliverList.separated(
                              itemBuilder: (context, index) {
                                final dietPlan = state.searchResults[index];
                                return DietCard(dietPlanEntity: dietPlan);
                              },
                              separatorBuilder: (context, index) => Gap(20),
                              itemCount: state.searchResults.length,
                            ),
                            SliverGap(20),
                          ],

                          if (state.searchStatus == StateStatus.loading &&
                              state.dietPlans.isEmpty) ...[
                            SliverFillRemaining(
                              child: Center(
                                child: SpinKitFadingCircle(
                                  size: 24,
                                  color: AppColors.primaryColor,
                                ),
                              ),
                            ),
                          ],

                          if (state.searchStatus == StateStatus.error) ...[
                            SliverFillRemaining(
                              child: Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    IconButton(
                                      onPressed: () {
                                        dietCategoryBloc.getDietsByCategory(
                                          category: widget.categoryName,
                                          categoryId: widget.categoryId,
                                        );
                                      },
                                      icon: Icon(Icons.replay_outlined),
                                    ),
                                    Text(
                                      'An error occurred while searching for "${searchController.text}"',
                                      style: TextStyle(color: Colors.red),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ],
                      );
                    }
                    return CustomScrollView(
                      slivers: [
                        if (state.dietPlans.isNotEmpty) ...[
                          SliverList.separated(
                            itemBuilder: (context, index) {
                              final dietPlan = state.dietPlans[index];
                              return DietCard(dietPlanEntity: dietPlan);
                            },
                            separatorBuilder: (context, index) => Gap(20),
                            itemCount: state.dietPlans.length,
                          ),
                          SliverGap(20),
                          SliverToBoxAdapter(
                            child: Center(child: getLoadMoreWidget(state)),
                          ),
                          SliverGap(20),
                        ],

                        if (state.status == StateStatus.empty) ...[
                          SliverFillRemaining(
                            child: Center(
                              child: Text(
                                'No diet plans found in this category',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        ],

                        if (state.status == StateStatus.loading &&
                            state.dietPlans.isEmpty) ...[
                          SliverFillRemaining(
                            child: Center(
                              child: SpinKitFadingCircle(
                                size: 24,
                                color: AppColors.primaryColor,
                              ),
                            ),
                          ),
                        ],

                        if (state.status == StateStatus.error &&
                            state.dietPlans.isEmpty) ...[
                          SliverFillRemaining(
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  IconButton(
                                    onPressed: () {
                                      dietCategoryBloc.getDietsByCategory(
                                        category: widget.categoryName,
                                        categoryId: widget.categoryId,
                                      );
                                    },
                                    icon: Icon(Icons.replay_outlined),
                                  ),
                                  Text(
                                    'An error occurred while fetching diets plans',
                                    style: TextStyle(color: Colors.red),
                                  ),
                                ],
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
      ),
    );
  }

  Widget getLoadMoreWidget(DietCategoryBlocState state) {
    if (state.hasMore && state.dietPlans.isNotEmpty) {
      return AppSecondaryButton(
        height: 41,
        width: 102,
        onTap: () {
          dietCategoryBloc.getMoreDietByCategory(
            category: widget.categoryName,
            categoryId: widget.categoryId,
          );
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
    if (state.dietPlans.isNotEmpty && state.status == StateStatus.loading) {
      return SpinKitFadingCircle(size: 24, color: AppColors.primaryColor);
    }
    return SizedBox.shrink();
  }
}
