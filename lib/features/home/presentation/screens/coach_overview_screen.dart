import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:marquee/marquee.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/utils/greeting.dart';
import 'package:muta_app/features/calls/bloc/call_bloc/call_bloc_state.dart';
import 'package:muta_app/features/coach/bloc/coach_overview_bloc/coach_overview_bloc.dart';
import 'package:muta_app/features/coach/bloc/coach_overview_bloc/coach_overview_bloc_state.dart';
import 'package:muta_app/features/home/presentation/section/missed_call_section.dart';
import 'package:muta_app/features/home/presentation/section/today_activity_section.dart';
import 'package:muta_app/features/home/presentation/widgets/health_nugget_card.dart';
import 'package:muta_app/features/muta_store/presentation/screen/muta_store_screen.dart';
import 'package:muta_app/features/notification/presentation/screen/notification_screen.dart';
import 'package:muta_app/features/user_profile/entites/user_entity.dart';
import 'package:muta_app/features/user_profile/model/repository/user_repository.dart';
import 'package:muta_app/locator.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/theme/app_text.dart';

class CoachOverviewScreen extends StatefulWidget {
  static const name = 'coach-overview';
  static const path = '/coach-overview';
  const CoachOverviewScreen({super.key});

  @override
  State<CoachOverviewScreen> createState() => _CoachOverviewScreenState();
}

class _CoachOverviewScreenState extends State<CoachOverviewScreen> {
  late final CoachOverviewBloc coachOverviewBloc;
  late final UserEntity? user;
  @override
  void initState() {
    super.initState();
    coachOverviewBloc = context.read<CoachOverviewBloc>();
    if (coachOverviewBloc.state.stateStatus == StateStatus.initial) {
      coachOverviewBloc.loadHomeScreen();
    }
    user = sl<UserRepository>().user;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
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
                              "${getGreeting()}, ${user?.firstName ?? ''}",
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
                        child: Column(
                          children: [
                            SvgPicture.asset('assets/svgs/store.svg'),
                            Text(
                              "Store",
                              style: AppText.tinyText.copyWith(
                                color: AppColors.primaryColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Gap(20),
                      InkWell(
                        onTap: () {
                          context.pushNamed(NotificationScreen.name);
                        },
                        child: Badge.count(
                          count: 10,
                          isLabelVisible: false,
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

            Expanded(
              child: BlocBuilder<CoachOverviewBloc, CoachOverviewBlocState>(
                builder: (context, state) {
                  if (state.stateStatus == StateStatus.error) {
                    return Center(
                      child: Column(
                        spacing: 10,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            state.errorMessage ??
                                "Something went wrong please try again",
                          ),
                          FilledButton(
                            onPressed: () {
                              coachOverviewBloc.loadHomeScreen();
                            },
                            style: FilledButton.styleFrom(
                              backgroundColor: AppColors.primaryColor,
                            ),
                            child: Text("Try again"),
                          ),
                        ],
                      ),
                    );
                  }
                  return RefreshIndicator(
                    onRefresh: () async {
                      await coachOverviewBloc.loadHomeScreen();
                    },
                    child: ListView(
                      children: [
                        if (state.stateStatus == StateStatus.loading &&
                            state.healthNuggetEntity == null) ...[
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20.0,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Shimmer.fromColors(
                                  baseColor: Colors.grey[300]!,
                                  highlightColor: Colors.grey[100]!,
                                  child: Container(
                                    height: 140,
                                    width: double.infinity,
                                    clipBehavior: Clip.antiAlias,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(7),
                                    ),
                                  ),
                                ),
                                Gap(24),
                              ],
                            ),
                          ),
                        ],
                        if (state.healthNuggetEntity != null) ...[
                          HealthNuggetCard(
                            healthNuggetEntity: state.healthNuggetEntity!,
                          ),
                          Gap(24),
                        ],

                        TodayActivitySection(state: state),
                        Gap(24),

                        if (user != null) ...[
                          MissedCallsSection(
                            callType: CallType.audio,
                            stateStatus: state.stateStatus,
                            missedAudioCalls: state.missedAudoCall,
                            userEntity: user!,
                          ),
                          Gap(24),
                        ],

                        if (user != null) ...[
                          MissedCallsSection(
                            stateStatus: state.stateStatus,
                            callType: CallType.video,
                            missedAudioCalls: state.missedVideoCall,
                            userEntity: user!,
                          ),
                          Gap(24),
                        ],
                        Gap(12),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
