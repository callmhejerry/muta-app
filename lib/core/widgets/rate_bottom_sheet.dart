import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';

class RateBottomSheet extends StatelessWidget {
  final String type;
  final VoidCallback onSubmit;
  final TextEditingController? controller;
  const RateBottomSheet({
    super.key,
    required this.type,
    this.controller,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(45),
          topRight: Radius.circular(45),
        ),
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Gap(42),
            Text(
              'Rate $type',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Gap(11),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Text(
                'Please let\'s know yout honest review about this $type',
                textAlign: TextAlign.center,
                style: AppText.bodyBase.copyWith(color: AppColors.neutrals),
              ),
            ),
            Gap(23),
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
                print(rating);
              },
            ),
            Spacer(),
            ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(8),
              child: TextFormField(
                minLines: 3,
                maxLines: 3,
                controller: controller,
                onTapOutside: (event) {
                  FocusManager.instance.primaryFocus?.unfocus();
                },
                style: AppText.bodyBase,
                decoration: InputDecoration(
                  hintStyle: AppText.bodyBase.copyWith(
                    color: Color(0xff9CA3AF),
                  ),
                  hintText: 'Add a note (Optional)',
                  border: InputBorder.none,
                  fillColor: Color(0xffF3F4F6),
                  filled: true,
                ),
              ),
            ),
            Gap(41),
            AppPrimaryButton(
              onTap: onSubmit,
              child: Text("Submit", style: AppText.buttonText),
            ),
            Gap(4),
          ],
        ),
      ),
    );
  }
}
