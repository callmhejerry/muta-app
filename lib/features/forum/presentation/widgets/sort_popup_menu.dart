import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';

class SortPopupMenu extends StatelessWidget {
  const SortPopupMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 15),
          child: Row(
            spacing: 5,
            children: [
              SvgPicture.asset('assets/svgs/sort.svg'),
              Text(
                'Sort Order',
                style: AppText.tinyText.copyWith(color: AppColors.neutrals),
              ),
            ],
          ),
        ),
        Divider(height: 0),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15),
          child: Text(
            'Alphabetically',
            style: AppText.tinyText.copyWith(color: Color(0xff9CA3AF)),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15),
          child: Text('A-Z', style: AppText.tinyText),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15),
          child: Text('Z-A', style: AppText.tinyText),
        ),
        Divider(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15),
          child: Text(
            'By Number of Members',
            style: AppText.tinyText.copyWith(color: Color(0xff9CA3AF)),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15),
          child: Text('Largest to Smallet', style: AppText.tinyText),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15),
          child: Text('Smallet to Largest', style: AppText.tinyText),
        ),
      ],
    );
  }
}
