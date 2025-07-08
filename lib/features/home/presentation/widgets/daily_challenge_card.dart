import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/utils/datetime_extention.dart';
import 'package:muta_app/features/home/blocs/daily_challenge_bloc/daily_challenge_bloc.dart';
import 'package:muta_app/features/home/entities/daily_challenge.dart';
import 'package:muta_app/features/home/presentation/screens/daily_challenge_screen.dart';

class DailyChallengeCard extends StatelessWidget {
  final DailyChallengeEntity dailyChallengeEntity;
  const DailyChallengeCard({super.key, required this.dailyChallengeEntity});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.read<DailyChallengeBloc>().getChallengeResult(
          challengeId: dailyChallengeEntity.id,
        );
        context.pushNamed(DailyChallengeScreen.name);
      },
      child: LayoutBuilder(
        builder: (context, constraint) {
          final maxWidth = constraint.maxWidth;
          final numberOfIcons = ((7 * maxWidth) ~/ 166);

          return Container(
            height: 119,
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.secondaryColor40),
              borderRadius: BorderRadius.circular(7),
              boxShadow: [
                BoxShadow(
                  color: Colors.white.withValues(alpha: .45),
                  blurRadius: 4,
                  blurStyle: BlurStyle.inner,
                  offset: Offset(0, 6),
                ),
                BoxShadow(
                  color: Colors.white.withValues(alpha: .5),
                  blurRadius: 4,
                  blurStyle: BlurStyle.inner,
                  offset: Offset(0, -6),
                ),
              ],
              color: AppColors.secondaryColor30,
            ),
            child: Stack(
              children: [
                Positioned(
                  top: -3,
                  left: 0,
                  right: 0,
                  child: Opacity(
                    opacity: .10,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(numberOfIcons, (index) {
                        if (index.isEven) {
                          return SvgPicture.asset('assets/svgs/sun.svg');
                        }
                        return SvgPicture.asset('assets/svgs/dum-bell.svg');
                      }),
                    ),
                  ),
                ),
                Positioned(
                  bottom: -3,
                  left: 0,
                  right: 0,
                  child: Opacity(
                    opacity: .10,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(numberOfIcons, (index) {
                        if (index.isEven) {
                          return SvgPicture.asset('assets/svgs/sun.svg');
                        }
                        return SvgPicture.asset('assets/svgs/dum-bell.svg');
                      }),
                    ),
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  top: 0,
                  bottom: 0,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset('assets/svgs/daily-challenge.svg'),
                      Gap(10),
                      Text(
                        'Daily Challenge',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Color(0xff024215),
                        ),
                      ),
                      Gap(5),
                      Text(
                        dailyChallengeEntity.date.formatDateWithTodayLabel(),
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: Color(0xff024215),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
