import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:muta_app/core/enums/sort_order.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/diet/bloc/diet_screen_bloc/diet_screen_bloc.dart';

class SortDietPopupMenu extends StatelessWidget {
  final VoidCallback usersDes;
  final VoidCallback usersAsc;

  final VoidCallback ratingDes;
  final VoidCallback ratingAsc;

  const SortDietPopupMenu({
    super.key,
    required this.ratingAsc,
    required this.ratingDes,
    required this.usersAsc,
    required this.usersDes,
  });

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
            'By Number of Users',
            style: AppText.tinyText.copyWith(color: Color(0xff9CA3AF)),
          ),
        ),
        InkWell(
          onTap: usersDes,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15),
            child: Text('Highest to Lowest', style: AppText.tinyText),
          ),
        ),
        InkWell(
          onTap: usersAsc,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15),
            child: Text('Lowest to Highest', style: AppText.tinyText),
          ),
        ),
        Divider(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15),
          child: Text(
            'By Rating',
            style: AppText.tinyText.copyWith(color: Color(0xff9CA3AF)),
          ),
        ),
        InkWell(
          onTap: ratingDes,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15),
            child: Text('Highest to Lowest', style: AppText.tinyText),
          ),
        ),
        InkWell(
          onTap: ratingAsc,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15),
            child: Text('Lowest to Highest', style: AppText.tinyText),
          ),
        ),
      ],
    );
  }
}
