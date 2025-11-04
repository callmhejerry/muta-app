import 'package:flutter/material.dart';

import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';

import '../../entities/subscription_category_entity.dart';

class SubscriptionPlanCategoryWidget extends StatelessWidget {
  final VoidCallback onSelect;
  final SubscriptionCategoryEntity categoryEntity;
  final bool isSelected;
  const SubscriptionPlanCategoryWidget({
    super.key,
    required this.categoryEntity,
    required this.isSelected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onSelect,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.accent.withValues(alpha: .10) : null,
          border: Border.all(
            color:
                isSelected
                    ? AppColors.accent
                    : Colors.grey.withValues(alpha: .7),
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          spacing: 10,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 11, vertical: 6),
                    decoration: BoxDecoration(
                      color:
                          isSelected
                              ? AppColors.accent
                              : Colors.grey.withValues(alpha: .7),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Text(
                      switch (categoryEntity.durationType) {
                        SubscriptionCategoryDurationType.annual =>
                          "Yearly Plan",
                        SubscriptionCategoryDurationType.monthly =>
                          'Monthly Plan',
                      },
                      style: AppText.tinyText.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  ...[
                    "Billed and recurring ${switch (categoryEntity.durationType) {
                      SubscriptionCategoryDurationType.annual => "Yearly Plan",
                      SubscriptionCategoryDurationType.monthly => 'Monthly Plan',
                    }}",
                    "Canel anytime",
                  ].map(
                    (s) => Text(
                      "* $s",
                      style: AppText.tinyText.copyWith(
                        color: AppColors.neutrals,
                      ),
                    ),
                  ),
                  Text(
                    switch (categoryEntity.durationType) {
                      SubscriptionCategoryDurationType.annual =>
                        '₦${categoryEntity.amount.toStringAsFixed(2)}/ year',
                      SubscriptionCategoryDurationType.monthly =>
                        '₦${categoryEntity.amount.toStringAsFixed(2)} / month',
                    },
                    style: TextStyle(
                      fontSize: 22,
                      fontFamilyFallback: ['Inter'],
                      color:
                          isSelected
                              ? AppColors.accent
                              : Colors.grey.withValues(alpha: .7),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              Icon(Icons.check_circle, color: AppColors.accent, size: 20)
            else
              Icon(
                Icons.circle_outlined,
                size: 20,
                color: Colors.grey.withValues(alpha: .7),
              ),
          ],
        ),
      ),
    );
  }
}
