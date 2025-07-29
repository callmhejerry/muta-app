import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/search_input_decoration.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/widgets/custom_popup_menu.dart';

import 'package:muta_app/features/forum/presentation/widgets/sort_popup_menu.dart';
import 'package:muta_app/features/home/presentation/widgets/current_plan_card.dart';
import 'package:muta_app/features/workout_plans/entities/workout_plan_entity.dart';
import 'package:muta_app/features/workout_plans/presentation/screen/workout_category_screen.dart';
import 'package:muta_app/features/workout_plans/presentation/screen/workout_details_screen.dart';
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
  @override
  Widget build(BuildContext context) {
    final sortPopupMenuController = CustomPopupMenuController();
    final workoutCategoryPopupMenuController = CustomPopupMenuController();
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
                  CustomPopupMenu(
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
                    content: SortPopupMenu(),
                    child: Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: SvgPicture.asset('assets/svgs/sort.svg'),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: TextField(
                        decoration: searchInputDecoration(
                          hintText: 'Search workout plans',
                        ),
                      ),
                    ),
                  ),
                  SliverGap(20),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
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
                      itemCount: 6,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 16,
                        mainAxisExtent: 39,
                        mainAxisSpacing: 13,
                      ),
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: () {
                            // TODO: PASS IN THE WORKOUT CATEORY
                            WorkoutCategoryScreen.goTo(
                              context,
                              categoryName: 'Weight Loss Plans',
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
                              child: Text(
                                'Weight Loss Plans',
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
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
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
                          CurrentPlanCard(
                            image: '',
                            subTitle: '5 days completed (5/30)',
                            title: 'Lower Body Training',
                            onTap: () {
                              context.pushNamed(
                                WorkoutDetailsScreen.name,
                                extra: WorkoutPlanEntity.sample,
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  SliverGap(25),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        spacing: 2,
                        children: [
                          CustomPopupMenu(
                            popupMenuController:
                                workoutCategoryPopupMenuController,
                            relativePosition: Offset(20, 35), // Fixed position
                            width: 198,
                            height: 172,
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
                            content: WorkoutCategoryPopup(),
                            child: Row(
                              spacing: 2,
                              children: [
                                Text(
                                  'Recommended For you',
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
                      itemCount: 4,
                      itemBuilder: (context, index) {
                        return SizedBox(
                          height: 147,
                          child: WorkoutPlanCard(
                            workoutPlanEntity: WorkoutPlanEntity.sample,
                          ),
                        );
                      },
                      separatorBuilder: (context, index) => Gap(20),
                    ),
                  ),
                  SliverGap(20),
                  SliverToBoxAdapter(
                    child: Center(
                      child: AppSecondaryButton(
                        height: 41,
                        width: 102,
                        onTap: () {},
                        child: Text(
                          'Load more',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.primaryColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SliverGap(20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
