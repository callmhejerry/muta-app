import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';

class ThankYouForRatingBottomSheet extends StatelessWidget {
  const ThankYouForRatingBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Gap(17),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Visibility.maintain(visible: false, child: Icon(Icons.close)),
              Text('Thank you for rating!', style: AppText.bodyLarge),
              InkWell(
                onTap: () {
                  context.pop();
                },
                child: Icon(Icons.close),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            children: [
              Gap(11),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Text(
                  'We really appreciate your honest review.',
                  textAlign: TextAlign.center,
                  style: AppText.bodyBase.copyWith(color: AppColors.neutrals),
                ),
              ),
              Gap(42),
              SvgPicture.asset('assets/svgs/big-check.svg'),
              Gap(41),
              AppPrimaryButton(
                onTap: () {
                  context.pop();
                },
                child: Text("Okay", style: AppText.buttonText),
              ),

              Gap(MediaQuery.paddingOf(context).bottom),
            ],
          ),
        ),
      ],
    );
  }
}
