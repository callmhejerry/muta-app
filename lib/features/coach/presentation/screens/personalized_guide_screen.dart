import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/features/coach/bloc/coach_guidance_bloc/coach_guidance_bloc.dart';
import 'package:muta_app/features/coach/bloc/coach_guidance_bloc/coach_guidance_bloc_event.dart';
import 'package:muta_app/features/coach/presentation/screens/view_recommeded_workout_plan.dart';
import 'package:muta_app/features/coach/presentation/screens/view_recommended_dietplan_screen.dart';
import 'package:muta_app/features/diet/bloc/coach_recommended_diet_plan/coach_recommended_diet_plan_bloc.dart';
import 'package:muta_app/features/diet/bloc/recommend_diet_bloc/recommend_diet_bloc.dart';
import 'package:muta_app/features/diet/presentation/screens/view_all_diet_screen.dart';
import 'package:muta_app/features/user_profile/entites/user_entity.dart';
import 'package:muta_app/features/workout_plans/presentation/screen/view_workout_plans_screen.dart';

import '../../../workout_plans/bloc/coach_recommended_workout_plan/coach_recommended_workout_plan_bloc.dart';
import '../../../workout_plans/bloc/recommend_workout_bloc/recommend_workout_bloc.dart'
    show RecommendWorkoutBloc;
import '../../bloc/coach_guidance_bloc/coach_guidance_bloc_state.dart';
import '../../domain/entity/coach_guidance_entity.dart';
import '../widgets/guidance_text_box.dart';
import '../widgets/guidance_widget.dart';
import '../widgets/plans_button.dart';

class PersonalizedGuideScreen extends StatefulWidget {
  final UserEntity user;

  const PersonalizedGuideScreen({super.key, required this.user});

  @override
  State<PersonalizedGuideScreen> createState() =>
      _PersonalizedGuideScreenState();
}

class _PersonalizedGuideScreenState extends State<PersonalizedGuideScreen> {
  ValueNotifier<bool> inTypingMode = ValueNotifier(false);
  TextEditingController guidanceController = TextEditingController();

  CoachGuidanceBloc get _coachGuidanceBloc => context.read<CoachGuidanceBloc>();
  CoachRecommendedDietPlanBloc get _coachRecommendedDietPlanBloc =>
      context.read();

  CoachRecommendedWorkoutPlanBloc get _coachRecommendedWorkoutPlanBloc =>
      context.read();

  bool inEditMode = false;
  CoachGuidanceEntity? guidance;

  @override
  void initState() {
    super.initState();
    _coachGuidanceBloc.add(GetCoachGuidanceEvent());
    if (AppConfig.userType == .user) {
      _coachRecommendedDietPlanBloc.getCoachRecommenededDietplans(
        coachId: widget.user.id,
      );
      _coachRecommendedWorkoutPlanBloc.getCoachRecommenededWorkoutplans(
        coachId: widget.user.id,
      );
    }
  }

  @override
  void dispose() {
    inTypingMode.dispose();
    guidanceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(switch (AppConfig.userType) {
          .coach => "Create Personalized Guide",
          .user => "From Coach ${widget.user.firstName} to you",
        }),
        leadingWidth: 40,
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Gap(16),
                  Text(
                    switch (AppConfig.userType) {
                      .coach =>
                        "Create personalized workout & diet plans for chinedu to help him reach his fitness goals faster",
                      .user =>
                        'Coach ${widget.user.firstName} personalized workout & diet plans are waiting for you – check them out below!',
                    },
                    textAlign: TextAlign.center,
                    style: AppText.smallText.copyWith(
                      color: AppColors.neutrals,
                    ),
                  ),
                  const Gap(17),
                  PlansButton(
                    onTapDietPlans: () {
                      if (AppConfig.userType == .coach) {
                        context.read<RecommendDietPlanBloc>().setUserId(
                          widget.user.id,
                        );
                        context.pushNamed(ViewAllDietScreen.name);
                      } else if (AppConfig.userType == .user) {
                        context.pushNamed(
                          ViewRecommendedDietplanScreen.name,
                          queryParameters: {
                            "coachId": widget.user.id,
                            "coachName":
                                "${widget.user.firstName} ${widget.user.lastName}",
                            "coachImage": widget.user.image?.imageUrl,
                            "isVerified": widget.user.isCoachVerified
                                .toString(),
                          },
                        );
                      }
                    },
                    onTapWorkoutPlans: () {
                      if (AppConfig.userType == .coach) {
                        context.read<RecommendWorkoutBloc>().setUserId(
                          widget.user.id,
                        );
                        context.pushNamed(ViewWorkoutPlansScreen.name);
                      } else if (AppConfig.userType == .user) {
                        context.pushNamed(
                          ViewRecommededWorkoutPlan.name,
                          queryParameters: {
                            "coachId": widget.user.id,
                            "coachName":
                                "${widget.user.firstName} ${widget.user.lastName}",
                            "coachImage": widget.user.image?.imageUrl,
                            "isVerified": widget.user.isCoachVerified
                                .toString(),
                          },
                        );
                      }
                    },
                  ),
                  const Divider(height: 40, color: Color(0xffD1D5DB)),
                  Text("General Suggestions & Advice", style: AppText.bodyBase),
                  const Gap(11),
                  Expanded(
                    child:
                        BlocBuilder<CoachGuidanceBloc, CoachGuidanceBlocState>(
                          builder: (context, state) {
                            if (state.guidances == null &&
                                state.getCoachGuidanceStatus ==
                                    StateStatus.loading) {
                              return const Center(
                                child: SpinKitFadingCircle(
                                  color: AppColors.primaryColor,
                                  size: 25,
                                ),
                              );
                            }

                            if (state.guidances != null &&
                                state.guidances!.isEmpty) {
                              return const EmptySuggestionsSection();
                            }

                            if (state.guidances != null &&
                                state.guidances!.isNotEmpty) {
                              return ListView.separated(
                                itemCount: state.guidances!.length,
                                separatorBuilder: (context, index) =>
                                    const Gap(16),
                                itemBuilder: (context, index) {
                                  final guidance = state.guidances![index];
                                  return GuidanceWidget(
                                    onRetry: () {
                                      if (AppConfig.userType == .coach) {
                                        switch (guidance.previousAction) {
                                          case "create":
                                            _coachGuidanceBloc.add(
                                              ResendCoachGuidanceEvent(
                                                guidance: guidance,
                                                userId: widget.user.id,
                                              ),
                                            );
                                            break;
                                          case "update":
                                            _coachGuidanceBloc.add(
                                              UpdateCoachGuidanceEvent(
                                                message: guidance.text,
                                                guidance: guidance,
                                              ),
                                            );
                                            break;
                                          case "markAsDone":
                                            _coachGuidanceBloc.add(
                                              MarkCoachGuidanceAsDoneEvent(
                                                coachGuidanceEntity: guidance,
                                              ),
                                            );
                                          default:
                                        }
                                      }
                                    },
                                    guidanceEntity: guidance,
                                    markAsDone: () {
                                      _coachGuidanceBloc.add(
                                        MarkCoachGuidanceAsDoneEvent(
                                          coachGuidanceEntity: guidance,
                                        ),
                                      );
                                    },
                                    onEdit: () {
                                      guidanceController.text = guidance.text;
                                      inEditMode = true;
                                      this.guidance = guidance;
                                      inTypingMode.value = true;
                                    },
                                  );
                                },
                              );
                            }

                            if (state.getCoachGuidanceStatus ==
                                StateStatus.error) {
                              return Center(
                                child: Column(
                                  children: [
                                    Text(
                                      state.errorMessage ??
                                          "Opps something went wrong",
                                      textAlign: TextAlign.center,
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        _coachGuidanceBloc.add(
                                          GetCoachGuidanceEvent(),
                                        );
                                      },
                                      child: Text("Retry"),
                                    ),
                                  ],
                                ),
                              );
                            }

                            return SizedBox();
                          },
                        ),
                  ),
                ],
              ),
            ),
          ),

          if (AppConfig.userType == UserType.coach)
            Positioned(
              right: 20,
              left: 20,
              bottom: 16,
              child: SafeArea(
                child: ValueListenableBuilder(
                  valueListenable: inTypingMode,
                  builder: (context, value, child) {
                    return AnimatedSwitcher(
                      duration: Durations.medium4,
                      switchInCurve: Curves.easeInOut,
                      switchOutCurve: Curves.easeInOutBack,
                      child: value
                          ? GuidanceTextBox(
                              onSend: () {
                                if (guidanceController.text.trim().isEmpty) {
                                  return;
                                }
                                if (inEditMode && guidance != null) {
                                  inEditMode = false;
                                  inTypingMode.value = false;
                                  _coachGuidanceBloc.add(
                                    UpdateCoachGuidanceEvent(
                                      message: guidanceController.text.trim(),
                                      guidance: guidance!,
                                    ),
                                  );
                                  guidanceController.clear();
                                  return;
                                }
                                _coachGuidanceBloc.add(
                                  SendCoachGuidanceEvent(
                                    message: guidanceController.text.trim(),
                                    userId: widget.user.id,
                                  ),
                                );

                                guidanceController.clear();
                              },
                              controller: guidanceController,
                              onCancel: () => inTypingMode.value = false,
                            )
                          : GuidanceTextEdit(
                              onTap: () {
                                inTypingMode.value = true;
                              },
                            ),
                    );
                  },
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class EmptySuggestionsSection extends StatelessWidget {
  const EmptySuggestionsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Spacer(flex: 115),
        Align(
          child: SizedBox(
            width: 269,
            child: Column(
              children: [
                SvgPicture.asset("assets/svgs/iconoir_suggestion.svg"),
                Gap(23),
                Text(
                  "You haven’t written any suggestion or advice yet",
                  textAlign: TextAlign.center,
                  style: AppText.bodyBase.copyWith(color: Color(0xff9CA3AF)),
                ),
              ],
            ),
          ),
        ),
        Spacer(flex: 249),
      ],
    );
  }
}
