import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/coach/presentation/screens/coach_profile_screen.dart';

class CoachCard extends StatelessWidget {
  const CoachCard({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.pushNamed(CoachProfileScreen.name);
      },
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: Color(0xffF8F8F8),
          boxShadow: [
            BoxShadow(
              color: Color(0xffE7E7E7).withValues(alpha: .25),
              offset: Offset(0, 3.7),
              blurRadius: 9,
            ),
          ],
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            Image.asset(
              'assets/images/coach.png',
              fit: BoxFit.cover,
              height: 120,
              width: double.infinity,
            ),
            Padding(
              padding: EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    spacing: 2,
                    children: [
                      Flexible(
                        child: Text(
                          'Coach Name',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppText.smallText.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Icon(
                        Icons.verified,
                        size: 16,
                        color: AppColors.secondaryColor,
                      ),
                    ],
                  ),
                  Text(
                    'Weight Loss, Weight Gain, +2',
                    style: TextStyle(
                      fontSize: 10,
                      color: Color(0xff808080),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            Divider(thickness: 1, color: Color(0xffC7C7C7), height: 0),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Icon(Icons.star, size: 16, color: Color(0xffFBBF24)),
                  Gap(4),
                  Text(
                    '4.5',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff8F8F8F),
                    ),
                  ),
                  Spacer(),
                  Text(
                    'Online',
                    style: TextStyle(
                      color: Color(0xff00C49A),
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Gap(4),
                  Container(
                    height: 7,
                    width: 7,
                    decoration: BoxDecoration(
                      color: Color(0xff00C49A),
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
