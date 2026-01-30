import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/coach/domain/entity/coach_entity.dart';
import 'package:muta_app/features/coach/presentation/screens/coach_profile_screen.dart';
import 'package:muta_app/features/coach/presentation/widgets/coach_card.dart';
import 'package:muta_app/features/subscription/bloc/payment_subscription_bloc/payment_subscription_bloc.dart';
import 'package:muta_app/features/subscription/bloc/payment_subscription_bloc/payment_subscription_state.dart';

import 'package:muta_app/features/subscription/data/repository/i_subscription_repository.dart';
import 'package:muta_app/features/subscription/presentation/screens/user_sharing_consent_screen.dart';
import 'package:muta_app/locator.dart';

class SelectCoachScreen extends StatefulWidget {
  static const name = 'select-coach-screen';
  static const path = '/select-coach-screen';
  const SelectCoachScreen({super.key, required this.email});

  final String? email;

  @override
  State<SelectCoachScreen> createState() => _SelectCoachScreenState();
}

class _SelectCoachScreenState extends State<SelectCoachScreen> {
  ValueNotifier<CoachEntity?> selectedCoach = ValueNotifier(null);
  Future<List<CoachEntity>>? coachFuture;

  @override
  void initState() {
    super.initState();
    coachFuture = sl<ISubscriptionRepository>().getCoaches();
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
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 19),
        child: Column(
          children: [
            ValueListenableBuilder(
              valueListenable: selectedCoach,
              builder: (context, value, child) {
                return FutureBuilder(
                  future: coachFuture,
                  builder: (context, asyncSnapshot) {
                    switch (asyncSnapshot.connectionState) {
                      case ConnectionState.waiting:
                        return Expanded(
                          child: Center(
                            child: SpinKitFadingCircle(
                              color: AppColors.primaryColor,
                              size: 25,
                            ),
                          ),
                        );
                      case ConnectionState.done:
                        if (asyncSnapshot.hasData) {
                          if (asyncSnapshot.data!.isEmpty) {
                            return Expanded(
                              child: Center(
                                child: Column(
                                  mainAxisAlignment: .center,
                                  children: [
                                    Text(
                                      "No coaches found",
                                      textAlign: .center,
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }
                          return Expanded(
                            child: GridView.builder(
                              itemCount: asyncSnapshot.data!.length,
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    mainAxisSpacing: 12,
                                    crossAxisSpacing: 12,
                                    mainAxisExtent: 175,
                                  ),
                              itemBuilder: (context, index) {
                                final coach = asyncSnapshot.data![index];
                                return CoachCard(
                                  showBorder:
                                      selectedCoach.value?.id == coach.id,
                                  coachEntity: coach,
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
                                            yearsOfExperience: coach.yoe
                                                .toString(),
                                            onSelect: () {
                                              selectedCoach.value = coach;
                                              context
                                                  .read<
                                                    PaymentSubscriptionBloc
                                                  >()
                                                  .selectCoach(
                                                    coachId: coach.id,
                                                  );
                                            },
                                          );
                                        },
                                      ),
                                    );
                                  },
                                );
                              },
                            ),
                          );
                        } else {
                          return Expanded(
                            child: Center(
                              child: Column(
                                spacing: 10,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    asyncSnapshot.error.toString(),
                                    textAlign: TextAlign.center,
                                  ),
                                  FilledButton(
                                    style: FilledButton.styleFrom(
                                      backgroundColor: AppColors.primaryColor,
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        coachFuture =
                                            sl<ISubscriptionRepository>()
                                                .getCoaches();
                                      });
                                    },
                                    child: Text("Try again"),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }
                      default:
                        return SizedBox();
                    }
                  },
                );
              },
            ),

            ValueListenableBuilder(
              valueListenable: selectedCoach,
              builder: (context, value, child) {
                if (value != null) {
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    child:
                        BlocBuilder<
                          PaymentSubscriptionBloc,
                          PaymentSubscriptionState
                        >(
                          builder: (context, state) {
                            return AppPremiumButton(
                              showLoading:
                                  state.stateStatus == StateStatus.loading,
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

                                if (widget.email != null) {
                                  context.read<PaymentSubscriptionBloc>().gift(
                                    context: context,
                                    email: widget.email!,
                                  );
                                  return;
                                }

                                context
                                    .read<PaymentSubscriptionBloc>()
                                    .subcribe(context: context);
                              },
                              child: Text(
                                "Continue",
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
      ),
    );
  }
}
