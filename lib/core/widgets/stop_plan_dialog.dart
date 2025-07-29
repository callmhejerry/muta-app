import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';

class StopPlanDialog extends StatefulWidget {
  final String plan;
  const StopPlanDialog({super.key, required this.plan});

  @override
  State<StopPlanDialog> createState() => _StopPlanDialogState();
}

class _StopPlanDialogState extends State<StopPlanDialog> {
  double? rating;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(7),
          color: Colors.white,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Gap(18),
            Text(
              'When you stop this plan, you will lose the information that tracked your ${widget.plan} progress. You can restart the plan at any time.',
              textAlign: TextAlign.center,
              style: AppText.smallText,
            ),
            Gap(35),
            Text(
              'Rate plan',
              style: AppText.smallText.copyWith(fontWeight: FontWeight.w600),
            ),
            Gap(6),
            RatingBar(
              initialRating: 0,
              minRating: 0,
              direction: Axis.horizontal,
              allowHalfRating: false,
              itemCount: 5,
              itemPadding: EdgeInsets.symmetric(horizontal: 4.0),
              ratingWidget: RatingWidget(
                full: SvgPicture.asset('assets/svgs/star-filled.svg'),
                half: SvgPicture.asset('assets/svgs/star-filled.svg'),
                empty: SvgPicture.asset('assets/svgs/star-outline.svg'),
              ),
              onRatingUpdate: (rating) {
                this.rating = rating;
              },
            ),
            Gap(30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: () {
                    context.pop((false, rating));
                  },
                  child: Text(
                    "DISMISS",
                    style: AppText.smallText.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColors.neutrals,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    context.pop((true, rating));
                  },
                  child: Text(
                    "STOP PLAN",
                    style: AppText.smallText.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColors.error,
                    ),
                  ),
                ),
              ],
            ),
            Gap(10),
          ],
        ),
      ),
    );
  }
}
