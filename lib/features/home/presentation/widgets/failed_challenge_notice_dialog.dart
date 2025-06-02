import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/enums/challenge_type.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/home/presentation/screens/home_screen.dart';

class FailedChallengeNoticeDialog extends StatelessWidget {
  final VoidCallback? onAccept;
  final ChallengeType challengeType;
  const FailedChallengeNoticeDialog({
    super.key,
    this.onAccept,
    required this.challengeType,
  });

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
            "You weren't able to complete ${challengeType == ChallengeType.daily ? "today's" : "this week's"} challenge ☹️",
            textAlign: TextAlign.center,
            style: AppText.bodyBase.copyWith(
              fontWeight: FontWeight.w600,
              fontSize: 15,
            ),
          ),
          Text(
            "Try again ${challengeType == ChallengeType.daily ? 'tomorrow!' : 'next week!'}",
            textAlign: TextAlign.center,
            style: AppText.bodyBase.copyWith(
              fontWeight: FontWeight.w600,
              fontSize: 15,
            ),
          ),
          Gap(30),
          AppPrimaryButton(
            child: Text('Back to home', style: AppText.buttonText),
            onTap: () {
              if (onAccept != null) {
                onAccept!();
              }
              context.goNamed(HomeScreen.name);
            },
          ),
        ],
      ),
    );
  }
}
