import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:marquee/marquee.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/home/presentation/widgets/current_plan_card.dart';
import 'package:muta_app/features/home/presentation/widgets/daily_challenge_card.dart';
import 'package:muta_app/features/diet/presentation/widgets/diet_card.dart';
import 'package:muta_app/features/home/presentation/widgets/health_nugget_card.dart';
import 'package:muta_app/features/muta_store/presentation/screen/muta_store_screen.dart';
import 'package:muta_app/features/workout_plans/presentation/widgets/workout_plan_card.dart';
import 'package:muta_app/features/home/presentation/widgets/quick_stat_card.dart';
import 'package:muta_app/features/home/presentation/widgets/weekly_challenge_card.dart';
import 'package:muta_app/features/notification/screen/notification_screen.dart';
import 'package:muta_app/features/user_profile/model/repository/user_repository.dart';
import 'package:muta_app/locator.dart';
import 'package:cached_network_image/cached_network_image.dart';

class HomeScreen extends StatelessWidget {
  static const name = 'home';
  static const path = '/home';
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.only(
                  top: 15.63,
                  bottom: 15.63,
                  left: 20,
                  right: 20,
                ),
                child: StreamBuilder(
                  initialData: sl<UserRepository>().user,
                  stream: sl<UserRepository>().userStream,
                  builder: (context, asyncSnapshot) {
                    final user = asyncSnapshot.data;

                    return Row(
                      children: [
                        ClipOval(
                          child: Container(
                            height: 36,
                            width: 36,
                            color: AppColors.primaryColor,
                            child:
                                user?.image != null
                                    ? CachedNetworkImage(imageUrl: user!.image!)
                                    : null,
                          ),
                        ),
                        Gap(10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Good morning, ${user?.firstName ?? ''}",
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  height: 1.6,
                                ),
                              ),
                              SizedBox(
                                height: 19,
                                child: Marquee(
                                  text: 'Remember to drink water this morning',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  scrollAxis: Axis.horizontal,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  blankSpace: 10.0,
                                  velocity: 100.0,
                                  pauseAfterRound: Duration(seconds: 1),
                                  startPadding: 0.0,
                                  accelerationDuration: Duration(seconds: 3),
                                  accelerationCurve: Curves.linear,
                                  decelerationDuration: Duration(
                                    milliseconds: 500,
                                  ),
                                  decelerationCurve: Curves.easeOut,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Gap(20),
                        InkWell(
                          onTap: () {
                            context.pushNamed(MutaStoreScreen.name);
                          },
                          child: SvgPicture.asset('assets/svgs/store.svg'),
                        ),
                        Gap(20),
                        InkWell(
                          onTap: () {
                            context.pushNamed(NotificationScreen.name);
                          },
                          child: Badge(
                            child: Icon(
                              Icons.notifications_outlined,
                              color: Color(0xff777777),
                              size: 24,
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              HealthNuggetCard(),
              Gap(20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  spacing: 19,
                  children: [
                    Expanded(child: DailyChallengeCard()),

                    Expanded(child: WeeklyChallengeCard()),
                  ],
                ),
              ),
              Gap(20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Text(
                  "Continue Plan",
                  style: AppText.bodyBase.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
              Gap(8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: CurrentPlanCard(),
              ),
              Gap(20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Quick Stats (Last 7 days)',
                      style: AppText.smallText.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.brandBlack,
                      ),
                    ),
                    InkWell(
                      onTap: () {},
                      child: Text(
                        'Go to Analysis',
                        style: AppText.smallText.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Gap(8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: QuickStatCard(),
              ),
              Gap(20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Recommended Plans',
                          style: AppText.smallText.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppColors.brandBlack,
                          ),
                        ),
                        Tooltip(
                          triggerMode: TooltipTriggerMode.tap,
                          margin: EdgeInsets.symmetric(horizontal: 50),
                          verticalOffset: 30,
                          preferBelow: false,
                          padding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          waitDuration: Duration(milliseconds: 1500),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(7),
                            boxShadow: [
                              BoxShadow(
                                color: Color(0xff777777).withValues(alpha: .25),
                                blurRadius: 4,
                                spreadRadius: 0,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          textStyle: AppText.tinyText.copyWith(
                            color: Color(0xff4b5563),
                          ),

                          message:
                              'The selection of these workout plans are based on the goals you provided when you signed up.',
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Icon(
                              Icons.info_outline,
                              color: Color(0xff777777),
                              size: 18,
                            ),
                          ),
                        ),
                      ],
                    ),
                    InkWell(
                      onTap: () {},
                      child: Text(
                        'View all',
                        style: AppText.smallText.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Gap(8),
              SizedBox(
                height: 151,
                child: ListView.separated(
                  separatorBuilder: (context, index) => Gap(24),
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  itemBuilder: (context, index) {
                    return WorkoutPlanCard();
                  },
                  itemCount: 6,
                  scrollDirection: Axis.horizontal,
                ),
              ),
              Gap(20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Popular Plans',
                          style: AppText.smallText.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppColors.brandBlack,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Gap(8),
              SizedBox(
                height: 151,
                child: ListView.separated(
                  separatorBuilder: (context, index) => Gap(24),
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  itemBuilder: (context, index) {
                    return WorkoutPlanCard();
                  },
                  itemCount: 6,
                  scrollDirection: Axis.horizontal,
                ),
              ),
              Gap(20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Recommended Diet Plans',
                          style: AppText.smallText.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppColors.brandBlack,
                          ),
                        ),
                      ],
                    ),
                    InkWell(
                      onTap: () {},
                      child: Text(
                        'View all',
                        style: AppText.smallText.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Gap(8),
              SizedBox(
                height: 147,
                child: ListView.separated(
                  separatorBuilder: (context, index) => Gap(24),
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  itemBuilder: (context, index) {
                    return DietCard();
                  },
                  itemCount: 6,
                  scrollDirection: Axis.horizontal,
                ),
              ),
              Gap(20),
            ],
          ),
        ),
      ),
    );
  }
}
