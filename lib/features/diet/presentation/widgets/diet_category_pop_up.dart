import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';

import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/diet/bloc/diet_screen_bloc/diet_screen_bloc.dart';

class DietCategoryPopUp extends StatelessWidget {
  final int selectedIndex;
  final List<String> categories;
  final VoidCallback hidePopup;
  const DietCategoryPopUp({
    super.key,
    required this.categories,
    required this.selectedIndex,
    required this.hidePopup,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Gap(16),

        ...List.generate(categories.length, (index) {
          final category = categories[index];
          return InkWell(
            onTap: () {
              context.read<DietScreenBloc>().selectDietCategory(index: index);
              hidePopup();
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 8.0,
                horizontal: 15,
              ),
              child: Text(
                category,
                style: AppText.tinyText.copyWith(
                  color:
                      index == selectedIndex
                          ? AppColors.primaryColor
                          : AppColors.brandBlack,
                ),
              ),
            ),
          );
        }),

        Gap(16),
      ],
    );
  }
}
