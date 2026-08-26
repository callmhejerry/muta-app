import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:gap/gap.dart' show Gap;
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/enums/challenge_type.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/home/blocs/daily_challenge_bloc/daily_challenge_state.dart';
import 'package:muta_app/features/home/blocs/weekly_challenge_bloc/weekly_challenge_bloc.dart';
import 'package:muta_app/features/home/blocs/weekly_challenge_bloc/weekly_challenge_bloc_state.dart';
import 'package:muta_app/features/home/entities/daily_challenge.dart';
import 'package:muta_app/features/home/presentation/screens/home_screen.dart';
import 'package:muta_app/features/home/presentation/widgets/challenge_task_widget.dart';
import 'package:muta_app/features/home/presentation/widgets/completed_challenge_notice_dialog.dart';
import 'package:muta_app/features/home/presentation/widgets/exit_challenge_notice_dialog.dart';
import 'package:muta_app/features/home/presentation/widgets/failed_challenge_notice_dialog.dart';
import 'package:muta_app/features/home/presentation/widgets/weekly_challenge_big_card.dart';

import 'package:muta_app/router/user_shell_route.dart';

class WeeklyChallengeScreen extends StatefulWidget {
  static const name = 'weekly-challenge-screen';
  static const path = '/weekly-challenge';
  const WeeklyChallengeScreen({super.key});

  @override
  State<WeeklyChallengeScreen> createState() => _WeeklyChallengeScreenState();
}

class _WeeklyChallengeScreenState extends State<WeeklyChallengeScreen> {
  Timer? timer;

  WeeklyChallengeBloc get weeklyChallengeBloc =>
      context.read<WeeklyChallengeBloc>();
  late final ValueNotifier<int> timeCounter;

  @override
  void initState() {
    super.initState();
    final durationInMinutes =
        weeklyChallengeBloc.state.weeklyChallengeEntity!.durationInMinutes;
    timeCounter = ValueNotifier(durationInMinutes * 60);
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {},
      child: Scaffold(
        body: BlocBuilder<WeeklyChallengeBloc, WeeklyChallengeBlocState>(
          builder: (context, state) {
            final weeklyChallenge = state.weeklyChallengeEntity!;
            if (state.stateStatus == StateStatus.loading) {
              return SpinKitFadingCircle(
                color: AppColors.primaryColor,
                size: 30,
              );
            }

            return Stack(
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
                        colors: [Color(0xffB9D8FC), Colors.white],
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
                          WeeklyChallengeBigCard(
                            weeklyChallengeEntity: weeklyChallenge,
                          ),
                          Gap(22),
                          Row(
                            children: [
                              Expanded(
                                child: Container(
                                  height: 2,
                                  color: Color(0xffA1CBFB),
                                ),
                              ),
                              Gap(21),
                              switch (state.challengeStatus) {
                                ChallengeStatus.started =>
                                  ValueListenableBuilder<int>(
                                    valueListenable: timeCounter,
                                    builder: (context, seconds, _) {
                                      final minutes = (seconds ~/ 60)
                                          .toString()
                                          .padLeft(2, '0');
                                      final remainingSeconds = (seconds % 60)
                                          .toString()
                                          .padLeft(2, '0');
                                      return Text(
                                        'Time remaining $minutes:$remainingSeconds',
                                        style: AppText.bodyLarge.copyWith(
                                          color: Color(0xff4B5563),
                                        ), // Customize as needed
                                      );
                                    },
                                  ),
                                ChallengeStatus.ended => Text(
                                  'Time exhausted',
                                  style: AppText.bodyLarge.copyWith(
                                    color: Color(0xff4B5563),
                                  ),
                                ),
                                _ => Text(
                                  weeklyChallenge.title,
                                  style: AppText.bodyLarge.copyWith(
                                    color: Color(0xff4B5563),
                                  ),
                                ),
                              },
                              Gap(21),
                              Expanded(
                                child: Container(
                                  height: 2,
                                  color: Color(0xffA1CBFB),
                                ),
                              ),
                            ],
                          ),
                          Gap(22),
                          buildCard(
                            content: weeklyChallenge.goal,
                            title: 'Goal',
                          ),
                          Gap(16),
                          if (state.challengeStatus ==
                                  ChallengeStatus.started ||
                              state.challengeStatus == ChallengeStatus.ended)
                            buildTasks(state.tasks!),
                          if (state.challengeStatus ==
                                  ChallengeStatus.notStarted ||
                              state.challengeStatus ==
                                  ChallengeStatus.completed) ...[
                            buildCard(
                              content:
                                  '${weeklyChallenge.durationInMinutes} minutes',
                              title: 'Duration',
                            ),
                            Gap(16),
                            buildCard(
                              content: weeklyChallenge.difficulty,
                              title: 'Difficulty',
                            ),
                            Gap(36),
                            if (state.challengeStatus ==
                                    ChallengeStatus.completed ||
                                state.challengeStatus ==
                                    ChallengeStatus.notStarted)
                              BlocListener<
                                WeeklyChallengeBloc,
                                WeeklyChallengeBlocState
                              >(
                                listenWhen: (prev, current) {
                                  return prev.startChallengeStatus !=
                                      current.startChallengeStatus;
                                },
                                listener: (context, state) {
                                  if (state.startChallengeStatus ==
                                      StateStatus.success) {
                                    timer = Timer.periodic(
                                      Duration(seconds: 1),
                                      (t) {
                                        if (t.tick ==
                                            weeklyChallenge.durationInMinutes *
                                                60) {
                                          weeklyChallengeBloc.endChallege();
                                          timer?.cancel();
                                          showDialog(
                                            context: context,
                                            builder: (context) {
                                              return Dialog(
                                                child:
                                                    FailedChallengeNoticeDialog(
                                                      challengeType:
                                                          ChallengeType.weekly,
                                                      onAccept: () {
                                                        context.goNamed(
                                                          HomeScreen.name,
                                                        );
                                                      },
                                                    ),
                                              );
                                            },
                                          );
                                        } else {
                                          timeCounter.value =
                                              (weeklyChallenge
                                                      .durationInMinutes *
                                                  60) -
                                              t.tick;
                                        }
                                      },
                                    );
                                  }
                                },
                                child: AppPrimaryButton(
                                  showLoading:
                                      state.startChallengeStatus ==
                                      StateStatus.loading,
                                  isDisabled:
                                      state.challengeStatus ==
                                      ChallengeStatus.completed,
                                  child: Text(
                                    'Start challenge',
                                    style: AppText.buttonText,
                                  ),
                                  onTap: () {
                                    if (state.challengeStatus ==
                                        ChallengeStatus.notStarted) {
                                      weeklyChallengeBloc.startChallenge();
                                    }
                                  },
                                ),
                              ),
                            Gap(16),
                          ],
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
                        if (state.challengeStatus == ChallengeStatus.started) {
                          showDialog(
                            context: context,
                            builder: (context) {
                              return Dialog(
                                child: ExitChallengeNoticeDialog(
                                  onAccept: () {
                                    weeklyChallengeBloc.reset();
                                    const HomeRoute().go(context);
                                  },
                                ),
                              );
                            },
                          );
                        } else {
                          context.pop();
                        }
                      },
                      icon: Icon(Icons.arrow_back, color: Color(0xff062549)),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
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
              border: Border(top: BorderSide(color: AppColors.primaryColor)),
              color: Color(0xffB9D8FC),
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

  Widget buildTasks(List<ChallengeTaskEntity> tasks) {
    return Column(
      children: [
        Text(
          'Tasks',
          style: AppText.bodyBase.copyWith(
            color: AppColors.neutrals,
            fontWeight: FontWeight.w600,
          ),
        ),
        Gap(20),
        ...List.generate(tasks.length, (index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: ChallengeTaskWidget(
              challengeTaskEntity: tasks[index],
              index: index + 1,
              onComplete: (taskId) {
                weeklyChallengeBloc.markTaskAsCompleted(
                  task: tasks[index],
                  onCompleted: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return Dialog(
                          child: CompletedChallengeNoticeDialog(
                            challengeType: ChallengeType.weekly,
                            onAccept: () {
                              const HomeRoute().go(context);
                            },
                          ),
                        );
                      },
                    );
                  },
                );
              },
            ),
          );
        }),
      ],
    );
  }
}
