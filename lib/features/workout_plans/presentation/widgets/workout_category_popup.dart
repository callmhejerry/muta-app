import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_colors.dart';

import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/workout_plans/bloc/workout_screen_bloc/workout_screen_bloc.dart';
import 'package:muta_app/features/workout_plans/bloc/workout_screen_bloc_m/workout_screen_bloc.dart';

class WorkoutCategoryPopup extends StatelessWidget {
  final WorkoutFeedKind selectedCategory;
  final List<WorkoutFeedKind> categories;
  final VoidCallback hidePopup;
  const WorkoutCategoryPopup({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.hidePopup,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Gap(10),

        ...List.generate(categories.length, (index) {
          final category = categories[index];
          return InkWell(
            onTap: () {
              context.read<WorkoutScreenBlocM>().selectWorkoutCategory(
                category,
              );
              hidePopup();
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 8.0,
                horizontal: 15,
              ),
              child: Text(
                category.name,
                style: AppText.tinyText.copyWith(
                  color:
                      category == selectedCategory
                          ? AppColors.primaryColor
                          : AppColors.brandBlack,
                ),
              ),
            ),
          );
        }),

        Gap(10),
      ],
    );
  }
}
