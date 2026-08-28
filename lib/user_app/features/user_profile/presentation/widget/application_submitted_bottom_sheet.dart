import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/user_app/features/home/blocs/coach_bottom_navigation_bloc/coach_navigation_bloc.dart';
import 'package:provider/provider.dart';

class ApplicationSubmittedBottomSheet extends StatelessWidget {
  const ApplicationSubmittedBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Gap(42),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Visibility.maintain(visible: false, child: Icon(Icons.close)),
                Text('Application Submitted!', style: AppText.bodyLarge),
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
                    'We’ll review your documents and notify you once your badge is approved. In the meantime, keep coaching great!',
                    textAlign: TextAlign.center,
                    style: AppText.bodyBase.copyWith(color: AppColors.neutrals),
                  ),
                ),
                Gap(42),
                SvgPicture.asset('assets/svgs/big-check.svg'),
                Gap(41),
                AppPrimaryButton(
                  onTap: () {
                    context.read<CoachNavigationBloc>().onTap(
                      context: context,
                      index: 0,
                    );
                  },
                  child: Text("Back to Overview", style: AppText.buttonText),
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
