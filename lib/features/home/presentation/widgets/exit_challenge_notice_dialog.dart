import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';

class ExitChallengeNoticeDialog extends StatelessWidget {
  final VoidCallback? onCancel;
  final VoidCallback? onAccept;
  const ExitChallengeNoticeDialog({super.key, this.onAccept, this.onCancel});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(7),
        color: Colors.white,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "You'll lose all your progress in this\nchallenge if you go back",
            textAlign: TextAlign.center,
            style: AppText.bodyBase.copyWith(
              fontWeight: FontWeight.w600,
              fontSize: 15,
            ),
          ),
          Gap(33),
          Row(
            spacing: 19,
            children: [
              Expanded(
                child: AppSecondaryButton(
                  height: 33,
                  child: Text(
                    "Cancel",
                    style: AppText.tinyText.copyWith(
                      fontSize: 12,

                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  onTap: () {
                    context.pop();
                    if (onCancel != null) {
                      onCancel!();
                    }
                  },
                ),
              ),
              Expanded(
                child: AppPrimaryButton(
                  height: 33,
                  child: Text(
                    'Yes, go back',
                    style: AppText.tinyText.copyWith(
                      fontSize: 12,

                      fontWeight: FontWeight.bold,
                      color: AppColors.brandWhite,
                    ),
                  ),
                  onTap: () {
                    if (onAccept != null) {
                      onAccept!();
                    }
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
