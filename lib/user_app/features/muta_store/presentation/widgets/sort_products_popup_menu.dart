import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:muta_app/core/enums/sort_order.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';

class SortProductsPopupMenu extends StatelessWidget {
  final Function(SortOrder) onSortOrderByPrice;
  final Function(SortOrder) onSortOrderByRating;

  const SortProductsPopupMenu({
    super.key,
    required this.onSortOrderByPrice,
    required this.onSortOrderByRating,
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
            'By Price Range',
            style: AppText.tinyText.copyWith(color: Color(0xff9CA3AF)),
          ),
        ),
        InkWell(
          onTap: () {
            onSortOrderByPrice(SortOrder.des);
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15),
            child: Text('Highest to Lowest', style: AppText.tinyText),
          ),
        ),
        InkWell(
          onTap: () {
            onSortOrderByPrice(SortOrder.asc);
          },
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
          onTap: () {
            onSortOrderByRating(SortOrder.des);
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15),
            child: Text('Highest to Lowest', style: AppText.tinyText),
          ),
        ),
        InkWell(
          onTap: () {
            onSortOrderByRating(SortOrder.asc);
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15),
            child: Text('Lowest to Highest', style: AppText.tinyText),
          ),
        ),
      ],
    );
  }
}
