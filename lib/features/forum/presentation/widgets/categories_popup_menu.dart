import 'package:flutter/material.dart';

import 'package:gap/gap.dart';

import 'package:muta_app/core/theme/app_text.dart';

class CategoriesPopupMenu extends StatelessWidget {
  const CategoriesPopupMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Gap(12),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15),
          child: Text('All Forums', style: AppText.tinyText),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15),
          child: Text('Popular Forums', style: AppText.tinyText),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15),
          child: Text('Newest Forums', style: AppText.tinyText),
        ),
        Divider(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15),
          child: Text('Most Active', style: AppText.tinyText),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15),
          child: Text("Forums You're in", style: AppText.tinyText),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15),
          child: Text('Forums You Created', style: AppText.tinyText),
        ),
      ],
    );
  }
}
