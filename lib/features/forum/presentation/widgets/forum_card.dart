import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';

class ForumCard extends StatelessWidget {
  final VoidCallback onTap;
  const ForumCard({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(7),
      onTap: onTap,
      child: Container(
        height: 235,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(7),
          border: Border.all(color: Color(0xffD1D5DB)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 96,
              child: Stack(
                children: [
                  Positioned(
                    left: 0,
                    right: 0,
                    child: Image.asset(
                      'assets/images/yoga-woman.jpg',
                      fit: BoxFit.cover,
                      height: 80,
                    ),
                  ),
                  Positioned(
                    left: 20,
                    top: 46,
                    child: Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          image: AssetImage('assets/images/forum-bg.jpg'),
                        ),
                        border: Border.all(width: 2, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Gap(12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    spacing: 3.5,
                    children: [
                      Expanded(
                        child: Text(
                          'Beginner Strength',
                          overflow: TextOverflow.ellipsis,
                          style: AppText.tinyText.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Icon(Icons.verified, color: Color(0xff05B037), size: 12),
                    ],
                  ),
                  Gap(6),
                  Text(
                    'A supportive space for new lifters to build strength and confidence. Share routines, ask questions, and get daily motivation. Weekly challenges + progress shoutouts every Friday!',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 10,
                      color: AppColors.neutrals,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Gap(6),
                  Row(
                    spacing: 3,
                    children: [
                      SvgPicture.asset('assets/svgs/people.svg'),
                      Expanded(
                        child: FittedBox(
                          child: Text(
                            '51.6K • Public Forum',
                            maxLines: 1,
                            style: TextStyle(
                              fontSize: 10,
                              color: AppColors.brandBlack,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Gap(21),
                  AppPrimaryButton(
                    onTap: () {},
                    height: 29,
                    child: Text(
                      'Join',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.brandWhite,
                        fontWeight: FontWeight.bold,
                      ),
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
