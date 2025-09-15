import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:marquee/marquee.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/home/blocs/health_nugget_bloc/health_nugget_bloc.dart';
import 'package:muta_app/features/home/blocs/health_nugget_bloc/health_nugget_state.dart';
import 'package:muta_app/features/home/presentation/widgets/health_nugget_card.dart';
import 'package:muta_app/features/muta_store/presentation/screen/muta_store_screen.dart';
import 'package:muta_app/features/notification/presentation/screen/notification_screen.dart';
import 'package:muta_app/features/user_profile/model/repository/user_repository.dart';
import 'package:muta_app/locator.dart';

class CoachOverviewScreen extends StatefulWidget {
  static const name = 'coach-overview';
  static const path = '/coach-overview';
  const CoachOverviewScreen({super.key});

  @override
  State<CoachOverviewScreen> createState() => _CoachOverviewScreenState();
}

class _CoachOverviewScreenState extends State<CoachOverviewScreen> {
  @override
  void initState() {
    super.initState();

    final HealthNuggetBloc healthNuggetBloc = context.read<HealthNuggetBloc>();
    healthNuggetBloc.getHealthNugget();
  }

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
                                user?.image?.imageUrl != null
                                    ? CachedNetworkImage(
                                      imageUrl: user!.image!.imageUrl!,
                                    )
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
              BlocBuilder<HealthNuggetBloc, HealthNuggetBlocState>(
                builder: (context, state) {
                  if (state.healthNuggetEntity != null) {
                    return HealthNuggetCard(
                      healthNuggetEntity: state.healthNuggetEntity!,
                    );
                  }
                  return SizedBox.shrink();
                },
              ),
              Gap(24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Today's Activity",
                      style: AppText.smallText.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    InkWell(
                      onTap: () {},
                      child: Text(
                        "Go to Chat",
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
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 17),
                margin: EdgeInsets.symmetric(horizontal: 20.0),
                decoration: BoxDecoration(
                  color: Color(0xffF5FAFF),
                  borderRadius: BorderRadius.circular(7),
                  border: Border.all(color: AppColors.primaryColor30),
                ),
                child: Column(
                  spacing: 16,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'New Chats Today',
                          style: AppText.smallText.copyWith(
                            color: AppColors.neutrals,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '30',
                          style: AppText.h4.copyWith(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Unread Messages',
                          style: AppText.smallText.copyWith(
                            color: AppColors.neutrals,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '30',
                          style: AppText.h4.copyWith(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Engagements',
                          style: AppText.smallText.copyWith(
                            color: AppColors.neutrals,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '30',
                          style: AppText.h4.copyWith(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              Gap(24),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Missed Voice Calls (1)",
                      style: AppText.smallText.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    InkWell(
                      onTap: () {},
                      child: Text(
                        "Go to Calls",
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
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                margin: const EdgeInsets.symmetric(horizontal: 20.0),
                decoration: BoxDecoration(
                  color: Color(0xffF5FAFF),
                  borderRadius: BorderRadius.circular(7),
                  border: Border.all(color: AppColors.primaryColor30),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 16,
                  children: [
                    Row(
                      spacing: 14,
                      children: [
                        CircleAvatar(radius: 40 / 2),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: 2,
                            children: [
                              Text(
                                'Chinedu Jeremiah',
                                style: AppText.bodyBase.copyWith(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text('1:53 PM, June 17', style: AppText.tinyText),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Row(
                      spacing: 11,
                      children: [
                        Expanded(
                          child: AppSecondaryButton(
                            height: 32,
                            onTap: () {},
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              spacing: 5,
                              children: [
                                Text(
                                  'Call back',
                                  style: AppText.tinyText.copyWith(
                                    color: AppColors.primaryColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SvgPicture.asset(
                                  'assets/svgs/call-filled.svg',
                                  height: 12,
                                  width: 12,
                                  colorFilter: ColorFilter.mode(
                                    AppColors.primaryColor,
                                    BlendMode.srcIn,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Expanded(
                          child: AppSecondaryButton(
                            height: 32,
                            onTap: () {},
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              spacing: 5,
                              children: [
                                Text(
                                  'Chat',
                                  style: AppText.tinyText.copyWith(
                                    color: AppColors.primaryColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SvgPicture.asset(
                                  'assets/svgs/chat-active.svg',
                                  height: 12,
                                  width: 12,
                                  colorFilter: ColorFilter.mode(
                                    AppColors.primaryColor,
                                    BlendMode.srcIn,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              Gap(24),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Missed Video Calls (1)",
                      style: AppText.smallText.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    InkWell(
                      onTap: () {},
                      child: Text(
                        "Go to Calls",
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
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                margin: const EdgeInsets.symmetric(horizontal: 20.0),
                decoration: BoxDecoration(
                  color: Color(0xffF5FAFF),
                  borderRadius: BorderRadius.circular(7),
                  border: Border.all(color: AppColors.primaryColor30),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 16,
                  children: [
                    Row(
                      spacing: 14,
                      children: [
                        CircleAvatar(radius: 40 / 2),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: 2,
                            children: [
                              Text(
                                'Chinedu Jeremiah',
                                style: AppText.bodyBase.copyWith(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text('1:53 PM, June 17', style: AppText.tinyText),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Row(
                      spacing: 11,
                      children: [
                        Expanded(
                          child: AppSecondaryButton(
                            onTap: () {},
                            height: 32,
                            child: Row(
                              spacing: 5,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Call back',
                                  style: AppText.tinyText.copyWith(
                                    color: AppColors.primaryColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SvgPicture.asset(
                                  'assets/svgs/call-filled.svg',
                                  height: 12,
                                  width: 12,
                                  colorFilter: ColorFilter.mode(
                                    AppColors.primaryColor,
                                    BlendMode.srcIn,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Expanded(
                          child: AppSecondaryButton(
                            height: 32,
                            onTap: () {},
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              spacing: 5,
                              children: [
                                Text(
                                  'Chat',
                                  style: AppText.tinyText.copyWith(
                                    color: AppColors.primaryColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SvgPicture.asset(
                                  'assets/svgs/chat-active.svg',
                                  height: 12,
                                  width: 12,
                                  colorFilter: ColorFilter.mode(
                                    AppColors.primaryColor,
                                    BlendMode.srcIn,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Gap(12),
            ],
          ),
        ),
      ),
    );
  }
}
