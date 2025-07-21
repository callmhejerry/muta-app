import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';

class ForumTimeHeader extends StatelessWidget {
  final String date;
  const ForumTimeHeader({super.key, required this.date});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Container(height: 1, color: AppColors.neutrals)),
        Gap(31.5),
        Text(date, style: AppText.tinyText.copyWith(color: AppColors.neutrals)),
        Gap(31.5),
        Expanded(child: Container(height: 1, color: AppColors.neutrals)),
      ],
    );
  }
}
