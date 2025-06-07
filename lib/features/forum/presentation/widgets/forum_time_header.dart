import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';

class ForumTimeHeader extends StatelessWidget {
  const ForumTimeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Container(height: 1, color: AppColors.neutrals)),
        Gap(31.5),
        Text(
          'June 1, 2025',
          style: AppText.tinyText.copyWith(color: AppColors.neutrals),
        ),
        Gap(31.5),
        Expanded(child: Container(height: 1, color: AppColors.neutrals)),
      ],
    );
  }
}
