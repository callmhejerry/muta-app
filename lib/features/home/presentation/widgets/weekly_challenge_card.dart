import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/features/home/blocs/weekly_challenge_bloc/weekly_challenge_bloc.dart';
import 'package:muta_app/features/home/entities/weekly_challenge_entity.dart';
import 'package:muta_app/features/home/presentation/screens/weekly_challenge_screen.dart';

class WeeklyChallengeCard extends StatelessWidget {
  final WeeklyChallengeEntity weeklyChallengeEntity;
  const WeeklyChallengeCard({super.key, required this.weeklyChallengeEntity});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.read<WeeklyChallengeBloc>().getChallengeResult(
          challengeId: weeklyChallengeEntity.id,
        );
        context.pushNamed(WeeklyChallengeScreen.name);
      },
      child: LayoutBuilder(
        builder: (context, constraint) {
          final maxWidth = constraint.maxWidth;
          final numberOfIcons = ((7 * maxWidth) ~/ 166);
          return Container(
            height: 119,
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.primaryColor40),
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
              color: AppColors.primaryColor30,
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
                          return SvgPicture.asset('assets/svgs/work-week.svg');
                        }
                        return SvgPicture.asset('assets/svgs/yoga.svg');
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
                          return SvgPicture.asset('assets/svgs/work-week.svg');
                        }
                        return SvgPicture.asset('assets/svgs/yoga.svg');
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
                      SvgPicture.asset('assets/svgs/calendar.svg'),
                      Gap(10),
                      Text(
                        'Weekly Challenge',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Color(0xff024215),
                        ),
                      ),
                      Gap(5),
                      Text(
                        'Week ${weeklyChallengeEntity.week}, ${DateFormat('E d').format(weeklyChallengeEntity.startDay)} - ${DateFormat('E d').format(weeklyChallengeEntity.endDay)}',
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
