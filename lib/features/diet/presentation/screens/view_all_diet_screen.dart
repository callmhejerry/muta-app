import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/search_input_decoration.dart';
import 'package:muta_app/features/diet/bloc/diet_screen_bloc/diet_screen_bloc.dart';
import 'package:muta_app/features/diet/entities/diet_plan_entity.dart';
import 'package:muta_app/features/diet/presentation/widgets/diet_category_pop_up.dart';
import 'package:muta_app/features/diet/presentation/widgets/diet_plan_section.dart';

import '../../../../core/enums/sort_order.dart';
import '../../../../core/enums/state_status.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/load_wrappers.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/custom_popup_menu.dart';
import '../../bloc/diet_screen_bloc/diet_screen_state_m.dart';
import '../widgets/diet_categories_section.dart';
import '../widgets/sort_diet_popup_menu.dart';
import 'diet_search_screen_state.dart';

class ViewAllDietScreen extends StatefulWidget {
  static const path = '/all-diet';
  static const name = "view-all-diet-screen";
  const ViewAllDietScreen({super.key});

  @override
  State<ViewAllDietScreen> createState() => _ViewAllDietScreenState();
}

class _ViewAllDietScreenState extends State<ViewAllDietScreen> {
  late final DietScreenBloc dietScreenBloc;
  late final TextEditingController searchController;

  final sortPopupMenuController = CustomPopupMenuController();

  CustomPopupMenuController categoryPopupMenuController =
      CustomPopupMenuController();

  @override
  void initState() {
    super.initState();
    searchController = TextEditingController();
    dietScreenBloc = context.read<DietScreenBloc>();
    dietScreenBloc.loadDietScreen(
      dietFeedKind: DietFeedKind.all,
      shouldLoadOngoingPlans: false,
    );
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
                  IconButton(
                    onPressed: () => context.pop(),
                    icon: Icon(Icons.arrow_back),
                  ),
                  Gap(20),
                  Text('Diet Plans', style: AppText.bodyLarge),
                  Spacer(),
                  BlocBuilder<DietScreenBloc, DietScreenBlocState>(
                    builder: (context, state) {
                      if (state.mode is BrowseMode) {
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
                  return RefreshIndicator(
                    onRefresh: () async {
                      await dietScreenBloc.loadDietScreen();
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
                                dietScreenBloc.searchForADietPlanByName(
                                  name: value,
                                );
                              },
                              decoration: searchInputDecoration(
                                hintText: 'Search diet plans',
                                suffixIcon: state.mode is SearchMode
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
                        if (state.mode is SearchMode)
                          DietSearchScreenState(
                            state: state.mode as SearchMode,
                            dietScreenBloc: dietScreenBloc,
                            searchController: searchController,
                          ),

                        if (state.mode is BrowseMode) ...[
                          DietPlansCategoriesSection(),
                          SliverToBoxAdapter(
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 20),
                              child: Row(
                                spacing: 2,
                                children: [
                                  CustomPopupMenu(
                                    shouldShowPopup: false,
                                    popupMenuController:
                                        categoryPopupMenuController,
                                    relativePosition: Offset(
                                      0,
                                      25,
                                    ), // Fixed position
                                    // width: 198,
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
                                    content: DietCategoryPopUp(
                                      onTap: (category) {
                                        // context
                                        //     .read<DietScreenBloc>()
                                        //     .selectDietCategory(category);
                                        // categoryPopupMenuController
                                        //     .removeOverlay();
                                      },
                                      categories: [DietFeedKind.all],
                                      selectedCategory:
                                          state.lastBrowse.currentKey.kind
                                              as DietFeedKind,
                                    ),
                                    child: Row(
                                      spacing: 2,
                                      children: [
                                        Text(
                                          (state.lastBrowse.currentKey.kind
                                                  as DietFeedKind)
                                              .name,
                                          style: AppText.smallText.copyWith(
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),

                                        // Icon(Icons.keyboard_arrow_down),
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
                          DietPlanSection(),
                          SliverGap(20),
                          SliverToBoxAdapter(
                            child: Center(child: getLoadMoreWidget(state)),
                          ),
                          SliverGap(20),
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

  Widget getLoadMoreWidget(DietScreenBlocState state) {
    final browse = state.mode as BrowseMode;
    final key = browse.currentKey;
    final cache = browse.feeds[key] ?? const PagingCache<DietPlanEntity>();
    if (cache.hasMore &&
        cache.status != StateStatus.loading &&
        cache.items.isNotEmpty) {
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

    if (cache.status == StateStatus.loading && cache.items.isNotEmpty) {
      return SpinKitFadingCircle(size: 24, color: AppColors.primaryColor);
    }
    return SizedBox.shrink();
  }
}
