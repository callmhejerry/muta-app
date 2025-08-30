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
import 'package:muta_app/core/utils/load_wrappers.dart';
import 'package:muta_app/core/utils/search_input_decoration.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/widgets/custom_popup_menu.dart';
import 'package:muta_app/core/widgets/error_screen.dart';
import 'package:muta_app/features/diet/bloc/diet_plan_bloc/diet_plan_bloc_state.dart';
import 'package:muta_app/features/diet/bloc/diet_screen_bloc/diet_screen_bloc.dart';
import 'package:muta_app/features/diet/bloc/diet_screen_bloc/diet_screen_state.dart';
import 'package:muta_app/features/diet/bloc/diet_screen_bloc_m/diet_screen_bloc.dart';
import 'package:muta_app/features/diet/bloc/diet_screen_bloc_m/diet_screen_state_m.dart';
import 'package:muta_app/features/diet/entities/diet_plan_entity.dart';
import 'package:muta_app/features/diet/presentation/screens/diet_category_screen.dart';
import 'package:muta_app/features/diet/presentation/screens/diet_details_screen.dart';
import 'package:muta_app/features/diet/presentation/screens/diet_search_screen_state.dart';
import 'package:muta_app/features/diet/presentation/widgets/diet_category_pop_up.dart';
import 'package:muta_app/features/diet/presentation/widgets/sort_diet_popup_menu.dart';
import 'package:muta_app/features/diet/presentation/widgets/diet_card.dart';
import 'package:muta_app/features/home/presentation/widgets/current_plan_card.dart';
import 'package:shimmer/shimmer.dart';

class DietScreen extends StatefulWidget {
  static const name = 'diet-screen';
  static const path = '/diet-screen';
  const DietScreen({super.key});

  @override
  State<DietScreen> createState() => _DietScreenState();
}

class _DietScreenState extends State<DietScreen> {
  late final DietScreenBlocM dietScreenBloc;
  late final TextEditingController searchController;

  final sortPopupMenuController = CustomPopupMenuController();

  CustomPopupMenuController categoryPopupMenuController =
      CustomPopupMenuController();

  @override
  void initState() {
    super.initState();
    searchController = TextEditingController();
    dietScreenBloc = context.read<DietScreenBlocM>();
    dietScreenBloc.loadDietScreen();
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
                  Text('Diet Plans', style: AppText.bodyLarge),
                  Spacer(),
                  BlocBuilder<DietScreenBlocM, DietScreenBlocStateM>(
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
              child: BlocBuilder<DietScreenBlocM, DietScreenBlocStateM>(
                builder: (context, state) {
                  return RefreshIndicator.adaptive(
                    color: AppColors.primaryColor,
                    strokeWidth: 2,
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
                                suffixIcon:
                                    state.mode is SearchMode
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
                          _OngoingDietPlanSecion(),

                          SliverGap(20),

                          _DietPlansCategoriesSection(),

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
                                      categories: DietFeedKind.values,
                                      selectedCategory:
                                          state.lastBrowse.currentKey.kind
                                              as DietFeedKind,
                                      hidePopup: () {
                                        categoryPopupMenuController
                                            .removeOverlay();
                                      },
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
                          _DietPlanSection(),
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
                                dietScreenBloc.loadDietScreen();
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

  Widget getLoadMoreWidget(DietScreenBlocStateM state) {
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

class _OngoingDietPlanSecion extends StatelessWidget {
  const _OngoingDietPlanSecion();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DietScreenBlocM, DietScreenBlocStateM>(
      buildWhen: (p, n) => p.ongoing != n.ongoing,
      builder: (context, state) {
        final o = state.ongoing;
        switch (o.status) {
          case StateStatus.loading:
            return SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Shimmer.fromColors(
                  baseColor: Colors.grey[300]!,
                  highlightColor: Colors.grey[100]!,
                  child: Column(
                    spacing: 10,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 70,
                        height: 14,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(7),
                        ),
                      ),
                      Container(
                        height: 106,

                        width: MediaQuery.sizeOf(context).width - 40,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(7),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          case StateStatus.success:
            final items = o.data!;
            if (items.isEmpty) return const SizedBox();

            return SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (o.status == StateStatus.success &&
                        o.data!.isNotEmpty) ...[
                      Text(
                        "Continue Plan",
                        style: AppText.bodyBase.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Gap(8),
                    ],
                    SizedBox(
                      height: 107,
                      child: SizedBox(
                        height: 120,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) {
                            final dietPlanEntity = items[index];
                            final numberOfDays = 10;

                            return CurrentPlanCard(
                              image: '',
                              subTitle: '5 days completed (5/$numberOfDays)',
                              title: dietPlanEntity.planTitle,
                              onTap: () {
                                context.pushNamed(
                                  DietDetailsScreen.name,
                                  extra: DietPlanEntity.sample,
                                );
                              },
                            );
                          },
                          separatorBuilder: (context, index) => Gap(10),
                          itemCount: items.length,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          default:
            return SliverToBoxAdapter(child: SizedBox.shrink());
        }
      },
    );
  }
}

class _DietPlansCategoriesSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DietScreenBlocM, DietScreenBlocStateM>(
      buildWhen: (p, n) => p.categories != n.categories,
      builder: (context, state) {
        final c = state.categories;
        Widget child;
        switch (c.status) {
          case StateStatus.loading:
            child = const SizedBox(
              height: 120,
              child: Center(child: CircularProgressIndicator()),
            );
            break;
          case StateStatus.error:
            child = Row(
              children: [
                const Expanded(child: Text('Failed to load categories.')),
                TextButton(
                  onPressed:
                      () =>
                          context.read<DietScreenBlocM>().onRetry('categories'),
                  child: const Text('Retry'),
                ),
              ],
            );
            break;
          case StateStatus.success:
            final cats = c.data!;
            child = GridView.builder(
              itemCount: cats.length,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisExtent: 39,
                mainAxisSpacing: 13,
              ),
              itemBuilder: (context, index) {
                final category = cats[index];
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
                      border: Border.all(color: Color(0xffD1D5DB)),
                    ),
                    alignment: Alignment.center,
                    padding: EdgeInsets.symmetric(vertical: 11),
                    child: FittedBox(
                      child: Text(category.title, style: AppText.tinyText),
                    ),
                  ),
                );
              },
            );
            break;
          default:
            child = const SizedBox.shrink();
            break;
        }

        if (c.data == null || c.data!.isEmpty) {
          return SliverToBoxAdapter(child: SizedBox.shrink());
        } else {
          return SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Categories',
                    style: AppText.smallText.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  child,
                  const SizedBox(height: 20),
                ],
              ),
            ),
          );
        }
      },
    );
  }
}

class _DietPlanSection extends StatelessWidget {
  const _DietPlanSection();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DietScreenBlocM, DietScreenBlocStateM>(
      buildWhen: (p, n) => p.mode != n.mode,
      builder: (context, state) {
        final browse = state.mode as BrowseMode;
        final key = browse.currentKey;
        final cache = browse.feeds[key] ?? const PagingCache<DietPlanEntity>();

        if (cache.status == StateStatus.loading) {
          return SliverFillRemaining(
            hasScrollBody: true,
            child: Shimmer.fromColors(
              baseColor: Colors.grey[300]!,
              highlightColor: Colors.grey[100]!,
              child: ListView.separated(
                itemCount: 4,
                padding: EdgeInsets.symmetric(horizontal: 20),
                itemBuilder: (context, index) {
                  return Container(
                    width: 280,
                    clipBehavior: Clip.antiAlias,
                    height: 151,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(7),
                    ),
                  );
                },
                separatorBuilder: (context, index) => Gap(20),
              ),
            ),
          );
        }
        if (cache.status == StateStatus.error) {
          return SliverFillRemaining(
            hasScrollBody: false,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(cache.errorMessage ?? "Failed to load diet plans"),
                const SizedBox(height: 8),
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.primaryColor,
                  ),
                  onPressed:
                      () => context.read<DietScreenBlocM>().onRetry('feed'),
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        if (cache.items.isEmpty) {
          return SliverFillRemaining(
            hasScrollBody: false,
            child: Center(child: Text('No Result found')),
          );
        }

        return SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          sliver: SliverList.separated(
            itemCount: cache.items.length,
            itemBuilder: (context, index) {
              final dietPlans = cache.items[index];
              return SizedBox(
                height: 147,
                child: DietCard(dietPlanEntity: dietPlans),
              );
            },
            separatorBuilder: (context, index) => Gap(20),
          ),
        );
      },
    );
  }
}
