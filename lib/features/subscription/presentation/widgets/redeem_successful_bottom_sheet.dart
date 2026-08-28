import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/user_app/features/home/blocs/user_bottom_navigation_bloc/user_bottom_navigation_bloc.dart';
import 'package:provider/provider.dart';

class RedeemSuccessfulBottomSheet extends StatelessWidget {
  const RedeemSuccessfulBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Gap(10),
          Align(
            alignment: Alignment.centerRight,
            child: IconButton(
              onPressed: () {
                context.pop();
              },
              icon: Icon(Icons.close),
            ),
          ),
          Gap(10),
          Align(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30.0),
              child: Text(
                "You've successfully redeemed your\nPremium subscription!",
                style: AppText.bodyLarge,
                textAlign: TextAlign.center,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              children: [
                Gap(24),
                SvgPicture.asset(
                  'assets/svgs/big-check.svg',
                  height: 89,
                  width: 89,
                ),
                Gap(24),
                Text(
                  "Enjoy exclusive access to expert-led\nworkouts and personalized fitness plans",
                  style: AppText.bodyBase.copyWith(color: AppColors.neutrals),
                  textAlign: TextAlign.center,
                ),
                Gap(40),
                AppPrimaryButton(
                  onTap: () {
                    context.read<UserBottomNavigationBloc>().onTap(
                      context: context,
                      index: 0,
                    );
                  },
                  child: Text("Got it!", style: AppText.buttonText),
                ),

                Gap(MediaQuery.paddingOf(context).bottom),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
