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
import 'package:muta_app/features/diet/presentation/screens/view_all_diet_screen.dart';
import 'package:muta_app/features/workout_plans/presentation/screen/view_workout_plans_screen.dart';

import '../../bloc/coach_guidance_bloc/coach_guidance_bloc_state.dart';
import '../../domain/entity/coach_guidance_entity.dart';
import '../widgets/guidance_text_box.dart';
import '../widgets/guidance_widget.dart';
import '../widgets/plans_button.dart';

class PersonalizedGuideScreen extends StatefulWidget {
  final String userId;
  const PersonalizedGuideScreen({super.key, required this.userId});

  @override
  State<PersonalizedGuideScreen> createState() =>
      _PersonalizedGuideScreenState();
}

class _PersonalizedGuideScreenState extends State<PersonalizedGuideScreen> {
  ValueNotifier<bool> inTypingMode = ValueNotifier(false);
  TextEditingController guidanceController = TextEditingController();

  CoachGuidanceBloc get _coachGuidanceBloc => context.read<CoachGuidanceBloc>();
  bool inEditMode = false;
  CoachGuidanceEntity? guidance;

  @override
  void initState() {
    super.initState();
    _coachGuidanceBloc.add(GetCoachGuidanceEvent());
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
        title: Text("Create Personalized Guide"),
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
                    "Create personalized workout & diet plans for chinedu to help him reach his fitness goals faster",
                    textAlign: TextAlign.center,
                    style: AppText.smallText.copyWith(
                      color: AppColors.neutrals,
                    ),
                  ),
                  const Gap(17),
                  PlansButton(
                    onTapDietPlans: () {
                      context.pushNamed(ViewAllDietScreen.name);
                    },
                    onTapWorkoutPlans: () {
                      context.pushNamed(ViewWorkoutPlansScreen.name);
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
                                      switch (guidance.previousAction) {
                                        case "create":
                                          _coachGuidanceBloc.add(
                                            ResendCoachGuidanceEvent(
                                              guidance: guidance,
                                              userId: widget.userId,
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
                                    userId: widget.userId,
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
