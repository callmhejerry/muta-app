
import 'package:flutter/material.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';


class PlansButton extends StatelessWidget {
  final VoidCallback onTapWorkoutPlans;
  final VoidCallback onTapDietPlans;

  const PlansButton({
    super.key,
    required this.onTapWorkoutPlans,
    required this.onTapDietPlans,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 14,
      children: [
        Expanded(
          child: InkWell(
            borderRadius: BorderRadius.circular(7),
            onTap: onTapWorkoutPlans,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 36, vertical: 9),
              decoration: BoxDecoration(
                color: Color(0xffE5E7F3),
                borderRadius: BorderRadius.circular(7),
                border: Border.all(color: Color(0xffD1D5DB)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 5,
                children: [
                  Flexible(
                    child: FittedBox(
                      child: Text(
                        "Workout Plans",
                        style: AppText.smallText.copyWith(
                          color: AppColors.brandBlack,
                        ),
                      ),
                    ),
                  ),
                  Icon(Icons.add, size: 14),
                ],
              ),
            ),
          ),
        ),
        Expanded(
          child: InkWell(
            onTap: onTapDietPlans,
            borderRadius: BorderRadius.circular(7),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 36, vertical: 9),
              decoration: BoxDecoration(
                color: Color(0xffE5E7F3),
                border: Border.all(color: Color(0xffD1D5DB)),
                borderRadius: BorderRadius.circular(7),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 5,
                children: [
                  Flexible(
                    child: FittedBox(
                      child: Text(
                        "Diet Plans",
                        style: AppText.smallText.copyWith(
                          color: AppColors.brandBlack,
                        ),
                      ),
                    ),
                  ),
                  Icon(Icons.add, size: 14),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
