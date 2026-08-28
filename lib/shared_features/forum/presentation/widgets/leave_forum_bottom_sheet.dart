import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';

class LeaveForumBottomSheet extends StatefulWidget {
  const LeaveForumBottomSheet({super.key});

  @override
  State<LeaveForumBottomSheet> createState() => _LeaveForumBottomSheetState();
}

class _LeaveForumBottomSheetState extends State<LeaveForumBottomSheet>
    with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return BottomSheet(
      onClosing: () {},
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 25),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: InkWell(
                  onTap: () {
                    context.pop();
                  },
                  child: Icon(Icons.close),
                ),
              ),
              Gap(16),
              Text(
                'Are you sure you want to leave Beginner Strength Club? You’ll lose access to the chat and member updates.',
                textAlign: TextAlign.center,
                style: AppText.bodyBase.copyWith(fontWeight: FontWeight.w600),
              ),
              Gap(24),
              Center(child: SvgPicture.asset('assets/svgs/leave.svg')),
              Gap(39),
              Row(
                spacing: 26,
                children: [
                  Expanded(
                    child: AppSecondaryButton(
                      onTap: () {},
                      child: Text(
                        'No, cancel',
                        style: AppText.bodyBase.copyWith(
                          color: AppColors.primaryColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: AppPrimaryErrorButton(
                      onTap: () {},
                      child: Text(
                        'Yes, leave',
                        style: AppText.bodyBase.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
      backgroundColor: Colors.white,
      animationController: BottomSheet.createAnimationController(this),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(45),
          topRight: Radius.circular(45),
        ),
      ),
    );
  }
}
