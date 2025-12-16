import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:intl/intl.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/diet/bloc/diet_plan_bloc/diet_plan_bloc.dart';
import 'package:muta_app/features/diet/entities/daily_meal_breakdown_entity.dart';
import 'package:muta_app/features/diet/presentation/widgets/meal_plan_widget.dart';

class DayMealPlanWidget extends StatefulWidget {
  final DailyMealBreakdownEntity dailyMealBreakdownEntity;
  final DateTime? date;
  const DayMealPlanWidget({
    super.key,
    required this.dailyMealBreakdownEntity,
    required this.date,
  });

  @override
  State<DayMealPlanWidget> createState() => _DayMealPlanWidgetState();
}

class _DayMealPlanWidgetState extends State<DayMealPlanWidget> {
  late final PageController _pageController;
  late final ValueNotifier<double> _pageIndex;

  @override
  void initState() {
    super.initState();
    _pageIndex = ValueNotifier(0);
    _pageController = PageController();

    _pageController.addListener(() {
      if (_pageController.page != null) {
        _pageIndex.value = _pageController.page!;
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _pageIndex.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 8,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Text(
            'Day ${widget.dailyMealBreakdownEntity.dayNumber} ${widget.date == null ? "" : "(${(DateFormat("MMMM d").format(widget.date!))})"}',
            style: AppText.bodyBase.copyWith(color: AppColors.neutrals),
          ),
        ),
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              constraints: BoxConstraints(maxHeight: 226),
              child: PageView.builder(
                controller: _pageController,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  final meal = widget.dailyMealBreakdownEntity.meals[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: MealPlanWidget(
                      meal: meal,
                      day: widget.date,
                      markAsEaten: () {
                        final DietPlanBloc dietPlanBloc = context
                            .read<DietPlanBloc>();
                        if (widget.date != null) {
                          if (!widget.date!.isAfter(DateTime.now())) {
                            dietPlanBloc.markMealPlanAsEaten(mealPlan: meal);
                          }
                        }
                      },
                    ),
                  );
                },

                itemCount: widget.dailyMealBreakdownEntity.meals.length,
              ),
            ),
            Positioned(
              left: 10,
              right: 10,
              top: 0,
              bottom: 0,
              child: ValueListenableBuilder(
                valueListenable: _pageIndex,
                builder: (context, value, _) {
                  return Row(
                    children: [
                      if (value > 0)
                        InkWell(
                          onTap: () {
                            _pageController.previousPage(
                              duration: Duration(milliseconds: 400),
                              curve: Curves.easeInOut,
                            );
                          },
                          child: Container(
                            height: 35,
                            width: 35,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Color(0xffD4D4D4)),
                              color: Colors.black.withValues(alpha: .1),
                            ),
                            child: Center(
                              child: Icon(Icons.arrow_back, size: 16),
                            ),
                          ),
                        ),
                      Spacer(),
                      if (value <
                          widget.dailyMealBreakdownEntity.meals.length - 1)
                        InkWell(
                          onTap: () {
                            _pageController.nextPage(
                              duration: Duration(milliseconds: 400),
                              curve: Curves.easeInOut,
                            );
                          },
                          child: Container(
                            height: 35,
                            width: 35,

                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Color(0xffD4D4D4)),
                              color: Colors.black.withValues(alpha: .1),
                            ),
                            child: Center(
                              child: Icon(Icons.arrow_forward, size: 16),
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}
