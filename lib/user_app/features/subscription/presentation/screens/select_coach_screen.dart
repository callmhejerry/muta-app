import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/shared_features/coach/domain/entities/coach_entity.dart';

import 'package:muta_app/shared_features/coach/presentation/screens/coach_profile_screen.dart';
import 'package:muta_app/shared_features/coach/presentation/widgets/coach_card.dart';
import 'package:muta_app/user_app/features/subscription/presentation/routes/subscription_route.dart';

import '../../bloc/payment_subscription_bloc/payment_subscription_bloc.dart';
import '../../bloc/payment_subscription_bloc/payment_subscription_state.dart';
import '../../bloc/select_coach_bloc/select_coach_bloc.dart';
import '../../bloc/select_coach_bloc/select_coach_bloc_event.dart';
import '../../bloc/select_coach_bloc/select_coach_bloc_state.dart';
import 'user_sharing_consent_screen.dart';

class SelectCoachScreen extends StatefulWidget {
  const SelectCoachScreen({super.key, required this.couponCode});

  final String? couponCode;

  @override
  State<SelectCoachScreen> createState() => _SelectCoachScreenState();
}

class _SelectCoachScreenState extends State<SelectCoachScreen> {
  ValueNotifier<CoachEntity?> selectedCoach = ValueNotifier(null);

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    selectedCoach.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Select a Coach'),
        automaticallyImplyLeading: true,
      ),
      body: SafeArea(
        child: BlocBuilder<SelectCoachBloc, SelectCoachBlocState>(
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 19),
              child: Column(
                children: [
                  switch (state) {
                    SelectCoachLoadedState state => _buildLoadedCoachesState(
                      state: state,
                      selectCoachNotifier: selectedCoach,
                    ),
                    SelectCoachLoadingState _ => Expanded(
                      child: Center(
                        child: SpinKitFadingCircle(
                          color: AppColors.primaryColor,
                          size: 25,
                        ),
                      ),
                    ),
                    SelectCoachErrorState state => Expanded(
                      child: Center(
                        child: Column(
                          spacing: 10,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              state.errorMessage,
                              textAlign: TextAlign.center,
                            ),
                            FilledButton(
                              style: FilledButton.styleFrom(
                                backgroundColor: AppColors.primaryColor,
                              ),
                              onPressed: () {
                                context.read<SelectCoachBloc>().add(
                                  SelectCoachLoadInitialCoaches(),
                                );
                              },
                              child: Text("Try again"),
                            ),
                          ],
                        ),
                      ),
                    ),
                    _ => SizedBox(),
                  },

                  ValueListenableBuilder(
                    valueListenable: selectedCoach,
                    builder: (context, value, child) {
                      if (value != null) {
                        return Padding(
                          padding: EdgeInsets.symmetric(vertical: 20),
                          child:
                              BlocConsumer<
                                PaymentSubscriptionBloc,
                                PaymentSubscriptionState
                              >(
                                listener: (context, state) {
                                  if (state.stateStatus == .success &&
                                      widget.couponCode != null) {
                                    SubscriptionSuccessScreenRoute().go(
                                      context,
                                    );
                                  }
                                },
                                builder: (context, state) {
                                  return AppPremiumButton(
                                    showLoading:
                                        state.stateStatus ==
                                        StateStatus.loading,
                                    onTap: () async {
                                      final shouldContinue =
                                          await Navigator.push<bool>(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) {
                                                return UserSharingConsentScreen();
                                              },
                                            ),
                                          );

                                      if (shouldContinue != true) return;
                                      if (!context.mounted) return;

                                      if (widget.couponCode != null) {
                                        context
                                            .read<PaymentSubscriptionBloc>()
                                            .redeemSubscription(
                                              widget.couponCode!,
                                              value.id,
                                            );
                                      } else {
                                        context
                                            .read<PaymentSubscriptionBloc>()
                                            .subcribe(context: context);
                                      }
                                    },
                                    child: Text(
                                      widget.couponCode == null
                                          ? "Continue"
                                          : "Redeem and activate premium",
                                      style: AppText.buttonText,
                                    ),
                                  );
                                },
                              ),
                        );
                      }
                      return SizedBox.shrink();
                    },
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

Widget _buildLoadedCoachesState({
  required SelectCoachLoadedState state,
  required ValueNotifier<CoachEntity?> selectCoachNotifier,
}) {
  if (state.coaches.isEmpty) {
    return Expanded(
      child: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [Text("No coaches found", textAlign: .center)],
        ),
      ),
    );
  } else {
    return ValueListenableBuilder(
      valueListenable: selectCoachNotifier,
      builder: (context, selectedCoach, child) {
        return Expanded(
          child: Column(
            spacing: 20,
            children: [
              Expanded(
                child: GridView.builder(
                  itemCount: state.coaches.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    mainAxisExtent: 175,
                  ),
                  itemBuilder: (context, index) {
                    final coach = state.coaches[index];
                    return CoachCard(
                      showBorder: selectedCoach?.id == coach.id,
                      firstName: coach.firstName,
                      image: coach.image,
                      lastName: coach.lastName,
                      specialties: coach.specialties,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return CoachProfileScreen(
                                fullname:
                                    '${coach.firstName} ${coach.lastName}',
                                gender: coach.gender,
                                image: coach.image,
                                isVerified: coach.isVerified,
                                location: coach.location,
                                specialties: coach.specialties,
                                yearsOfExperience: coach.yoe.toString(),
                                onSelect: () {
                                  selectCoachNotifier.value = coach;
                                  context
                                      .read<PaymentSubscriptionBloc>()
                                      .selectCoach(coachId: coach.id);
                                },
                              );
                            },
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
              if (state.hasMore)
                AppSecondaryButton(
                  height: 41,
                  width: 102,
                  onTap: () {
                    context.read<SelectCoachBloc>().add(
                      SelectCoachLoadMoreCoaches(),
                    );
                  },
                  child: state.stateStatus == .loading
                      ? SpinKitFadingCircle(
                          size: 20,
                          color: AppColors.brandWhite,
                        )
                      : Text(
                          'Load more',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.primaryColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                ),
            ],
          ),
        );
      },
    );
  }
}
