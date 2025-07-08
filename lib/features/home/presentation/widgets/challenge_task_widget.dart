import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/home/entities/daily_challenge.dart';

class ChallengeTaskWidget extends StatelessWidget {
  final int index;
  final ChallengeTaskEntity challengeTaskEntity;
  final Function(String) onComplete;

  const ChallengeTaskWidget({
    super.key,
    required this.challengeTaskEntity,
    required this.index,
    required this.onComplete,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: challengeTaskEntity,
      builder: (context, child) {
        return Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(7),
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                blurStyle: BlurStyle.inner,
                offset: Offset(0, 1),
                color: Color(0xFF040404).withValues(alpha: .25),
                blurRadius: 4,
                spreadRadius: 0,
              ),
            ],
          ),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.only(
                  top: 18,
                  bottom: 11,
                  left: 16,
                  right: 16,
                ),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xff6671BA), Color(0xff2B7BD5)],
                  ),
                ),
                child: Text(
                  " $index. ${challengeTaskEntity.title}",
                  style: AppText.smallText.copyWith(
                    color: Color(0xffF9FFFC),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Gap(15),
              Padding(
                padding: EdgeInsetsGeometry.only(
                  top: 15,
                  left: 24,
                  right: 24,
                  bottom: 20,
                ),
                child: switch (challengeTaskEntity.status) {
                  ChallengeTaskEntityStatus.done => Container(
                    height: 37,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.primaryColor10,
                      borderRadius: BorderRadius.circular(40),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: 8,
                      children: [
                        Text(
                          challengeTaskEntity.buttonTitle,
                          style: AppText.tinyText.copyWith(
                            color: AppColors.primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Icon(
                          Icons.check,
                          color: AppColors.primaryColor,
                          size: 16,
                        ),
                      ],
                    ),
                  ),
                  ChallengeTaskEntityStatus.notDone => Container(
                    height: 37,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Color(0xffFFEEEE),
                      borderRadius: BorderRadius.circular(40),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: 8,
                      children: [
                        Text(
                          'Not Done',
                          style: AppText.tinyText.copyWith(
                            color: Color(0xffFF5252),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Icon(Icons.close, color: Color(0xffFF5252), size: 16),
                      ],
                    ),
                  ),
                  _ => AppSecondaryButton(
                    height: 37,
                    showLoading:
                        challengeTaskEntity.status ==
                        ChallengeTaskEntityStatus.loading,
                    child: Text(
                      challengeTaskEntity.buttonTitle,
                      style: AppText.tinyText.copyWith(
                        color: AppColors.primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    onTap: () {
                      onComplete(challengeTaskEntity.id);
                    },
                  ),
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
