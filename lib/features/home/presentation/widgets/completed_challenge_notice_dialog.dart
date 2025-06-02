import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/enums/challenge_type.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/home/presentation/screens/home_screen.dart';

class CompletedChallengeNoticeDialog extends StatelessWidget {
  final VoidCallback? onAccept;
  final ChallengeType challengeType;
  const CompletedChallengeNoticeDialog({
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
            "Hooray! 👏🏽 You have completed ${challengeType == ChallengeType.daily ? "today’s" : "this week's"}  challenge. Nice work!",
            textAlign: TextAlign.center,
            style: AppText.bodyBase.copyWith(
              fontWeight: FontWeight.w600,
              fontSize: 15,
            ),
          ),
          Text(
            "Watch out for ${challengeType == ChallengeType.daily ? "tommorrow! " : "next week!"} 😉",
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
