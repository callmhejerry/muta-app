import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';

class FilterPopupMenu extends StatelessWidget {
  const FilterPopupMenu({super.key});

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
              SvgPicture.asset('assets/svgs/filter.svg'),
              Text(
                'Filter',
                style: AppText.tinyText.copyWith(color: AppColors.neutrals),
              ),
            ],
          ),
        ),
        Divider(height: 0),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15),
          child: Text('Weight Loss', style: AppText.tinyText),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15),
          child: Text('Weight Gain', style: AppText.tinyText),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15),
          child: Text('Muscle Gain', style: AppText.tinyText),
        ),
        Divider(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15),
          child: Text('Public Forums', style: AppText.tinyText),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15),
          child: Text('Private Forums', style: AppText.tinyText),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15),
          child: Text('Verified Forums', style: AppText.tinyText),
        ),
      ],
    );
  }
}
