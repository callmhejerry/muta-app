import 'package:flutter/material.dart';

import 'package:gap/gap.dart';

import 'package:muta_app/core/theme/app_text.dart';

class WorkoutCategoryPopup extends StatelessWidget {
  const WorkoutCategoryPopup({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Gap(16),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15),
          child: Text('All Plans', style: AppText.tinyText),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15),
          child: Text('Recommended For You', style: AppText.tinyText),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15),
          child: Text('Popular workout Plans', style: AppText.tinyText),
        ),

        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15),
          child: Text('Active workout Plans', style: AppText.tinyText),
        ),
        Gap(16),
      ],
    );
  }
}
