import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart' show Gap;
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/home/presentation/screens/home_screen.dart';
import 'package:muta_app/features/home/presentation/widgets/exit_challenge_notice_dialog.dart';

class DailyChallengeScreen extends StatelessWidget {
  static const name = 'Daily-challenge-screen';
  static const path = '/daily-challenge';
  const DailyChallengeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            left: 0,
            right: 0,
            height: 192,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xffB4F5C7), Colors.white],
                ),
                border: Border.all(color: Color(0xffAEF6C3)),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    Visibility.maintain(visible: false, child: AppBar()),
                    Gap(14),
                    DailyChallengeBigCard(),
                    Gap(22),
                    Row(
                      children: [
                        Expanded(
                          child: Container(height: 2, color: Color(0xffB3F4C6)),
                        ),
                        Gap(21),
                        Text(
                          "25-Min Core Burner",
                          style: AppText.bodyLarge.copyWith(
                            color: Color(0xff4B5563),
                          ),
                        ),
                        Gap(21),
                        Expanded(
                          child: Container(height: 2, color: Color(0xffB3F4C6)),
                        ),
                      ],
                    ),
                    Gap(22),
                    buildCard(
                      content:
                          'Complete 25-Min Core Burner workout + log your weight',
                      title: 'Goal',
                    ),
                    Gap(16),
                    buildCard(content: '25 minutes', title: 'Duration'),
                    Gap(16),
                    buildCard(content: 'Intermediate', title: 'Difficulty'),
                    Gap(36),
                    AppPrimaryButton(
                      child: Text('Start challenge', style: AppText.buttonText),
                      onTap: () {},
                    ),
                    Gap(16),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            right: 0,
            left: 0,
            child: AppBar(
              backgroundColor: Colors.transparent,
              leading: IconButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return Dialog(
                        child: ExitChallengeNoticeDialog(
                          onAccept: () {
                            context.goNamed(HomeScreen.name);
                          },
                        ),
                      );
                    },
                  );
                  // context.pop();
                },
                icon: Icon(Icons.arrow_back, color: Color(0xff024215)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Container buildCard({required String title, required String content}) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Color(0xffE9EAE9),
        border: Border.all(color: Color(0xffBCBCBC)),
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(vertical: 4, horizontal: 31),
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: Color(0xff45A15F))),
              color: Color(0xffCCE8D4),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
            child: Text(
              title,
              style: AppText.bodyBase.copyWith(
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 20),
            child: Text(
              content,
              textAlign: TextAlign.center,
              style: AppText.bodyBase.copyWith(color: Colors.black),
            ),
          ),
        ],
      ),
    );
  }
}

class DailyChallengeBigCard extends StatelessWidget {
  const DailyChallengeBigCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 155,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.secondaryColor40),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: [0.0, 0.1, 0.5, 0.9, 1],
          colors: [
            Colors.white.withValues(alpha: .85),
            AppColors.secondaryColor30,
            AppColors.secondaryColor30,
            AppColors.secondaryColor30,
            Colors.white.withValues(alpha: .85),
          ],
        ),
        borderRadius: BorderRadius.circular(7),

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
                children: List.generate(8, (index) {
                  if (index.isEven) {
                    return SvgPicture.asset(
                      'assets/svgs/sun.svg',
                      height: 28.5,
                      width: 28.5,
                    );
                  }
                  return SvgPicture.asset(
                    'assets/svgs/dum-bell.svg',
                    height: 28.5,
                    width: 28.5,
                  );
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
                children: List.generate(7, (index) {
                  if (index.isEven) {
                    return SvgPicture.asset(
                      'assets/svgs/sun.svg',
                      height: 28.5,
                      width: 28.5,
                    );
                  }
                  return SvgPicture.asset(
                    'assets/svgs/dum-bell.svg',
                    height: 28.5,
                    width: 28.5,
                  );
                }),
              ),
            ),
          ),
          Positioned(
            left: 25,
            right: 25,
            top: 0,
            bottom: 0,
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SvgPicture.asset(
                        'assets/svgs/daily-challenge.svg',
                        height: 32.5,
                        width: 32.5,
                      ),
                      Gap(16),
                      Text(
                        'Daily Challenge',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          color: Color(0xff024215),
                        ),
                      ),
                      Gap(8),
                      Text(
                        'Today, Mon 12',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color(0xff024215),
                        ),
                      ),
                    ],
                  ),
                ),
                Gap(20),
                Column(
                  spacing: 4,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'Streak',
                      style: AppText.tinyText.copyWith(
                        color: Color(0xff024215),
                      ),
                    ),
                    Row(
                      spacing: 8,
                      children: [
                        SvgPicture.asset(
                          'assets/svgs/notification-flash.svg',
                          height: 24,
                          width: 15,
                          colorFilter: ColorFilter.mode(
                            Color(0xff024215),
                            BlendMode.srcIn,
                          ),
                        ),
                        Text(
                          '21',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xff024215),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
