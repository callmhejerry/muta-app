import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/chats/presentation/screens/chat_screen.dart';

class CoachProfileScreen extends StatelessWidget {
  static const name = 'coach-profile';
  static const path = '/coach-profile';
  const CoachProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Coach Profile'),
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        image: AssetImage('assets/images/coach.png'),
                        fit: BoxFit.cover,
                      ),
                      border: Border.all(color: AppColors.neutrals),
                    ),
                  ),
                  Gap(16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 4,
                    children: [
                      Text(
                        'Chinedu Jeremiah',
                        style: AppText.smallText.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Icon(
                        Icons.verified,
                        color: AppColors.secondaryColor,
                        size: 16,
                      ),
                    ],
                  ),
                  Gap(11),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        children: [
                          Text(
                            'Online',
                            style: AppText.tinyText.copyWith(
                              color: AppColors.secondaryColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Gap(4),
                          Icon(
                            Icons.circle,
                            color: AppColors.secondaryColor,
                            size: 8,
                          ),
                        ],
                      ),
                      Container(
                        height: 17,
                        width: 1,
                        color: Color(0xffD1D5DB),
                        margin: EdgeInsets.symmetric(horizontal: 13),
                      ),
                      Row(
                        spacing: 5,
                        children: [
                          Icon(Icons.star, color: Color(0xffFFA726), size: 16),
                          Text(
                            '4.8',
                            style: AppText.tinyText.copyWith(
                              color: AppColors.neutrals,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        height: 17,
                        width: 1,
                        color: Color(0xffD1D5DB),
                        margin: EdgeInsets.symmetric(horizontal: 13),
                      ),
                      InkWell(
                        onTap: () {
                          context.pushNamed(ChatScreen.name);
                        },
                        child: SvgPicture.asset('assets/svgs/chats.svg'),
                      ),
                    ],
                  ),
                ],
              ),

              Gap(40),
              Column(
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Name',
                    style: AppText.smallText.copyWith(color: Color(0xff737373)),
                  ),
                  Text('Chinedu Jeremiah', style: AppText.bodyBase),
                ],
              ),
              Gap(24),
              Column(
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Gender',
                    style: AppText.smallText.copyWith(color: Color(0xff737373)),
                  ),
                  Text('Male', style: AppText.bodyBase),
                ],
              ),
              Gap(24),
              Column(
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Experience',
                    style: AppText.smallText.copyWith(color: Color(0xff737373)),
                  ),
                  Text('5+ years', style: AppText.bodyBase),
                ],
              ),
              Gap(24),
              Column(
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Location',
                    style: AppText.smallText.copyWith(color: Color(0xff737373)),
                  ),
                  Text('Lagos, NG', style: AppText.bodyBase),
                ],
              ),
              Gap(24),
              Column(
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Specialties',
                    style: AppText.smallText.copyWith(color: Color(0xff737373)),
                  ),

                  Wrap(
                    spacing: 21,
                    runSpacing: 16,
                    children:
                        [
                          'Weight gain',
                          'Weight loss',
                          'Nutrition',
                          'Fitness',
                          'Abs training',
                        ].map((specialty) {
                          return Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Color(0xffEBEDF0),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              specialty,
                              style: AppText.tinyText.copyWith(
                                color: AppColors.neutrals,
                              ),
                            ),
                          );
                        }).toList(),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
