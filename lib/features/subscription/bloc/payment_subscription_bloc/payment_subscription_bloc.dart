import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/features/paystack/paystack_webview.dart';
import 'package:muta_app/features/subscription/bloc/payment_subscription_bloc/payment_subscription_state.dart';
import 'package:muta_app/features/subscription/data/repository/i_subscription_repository.dart';
import 'package:muta_app/features/subscription/entities/subscription_category_entity.dart';
import 'package:muta_app/features/subscription/entities/subscription_plan_entity.dart';
import 'package:muta_app/features/subscription/presentation/screens/subscription_payment_confirmed_screen.dart';
import 'package:muta_app/features/user_profile/model/repository/user_repository.dart';
import 'package:muta_app/locator.dart';
import 'package:muta_app/router.dart';

class PaymentSubscriptionBloc extends Cubit<PaymentSubscriptionState> {
  ISubscriptionRepository subscriptionRepository;
  PaymentSubscriptionBloc({required this.subscriptionRepository})
    : super(
        PaymentSubscriptionState(
          paymentInitializationResponse: null,
          selectedCoachId: null,
          selectedSubcriptionEntity: null,
          selectedSubscriptionPlan: null,
          stateStatus: StateStatus.initial,
        ),
      );

  void selectCoach({required String coachId}) async {
    emit(state.copyWith(selectedCoachId: coachId));
  }

  void selectSubscriptionCategory({
    required SubscriptionCategoryEntity category,
    required SubscriptionPlanEntity plan,
  }) {
    emit(
      state.copyWith(
        selectedSubcriptionEntity: category,
        selectedSubscriptionPlan: plan,
      ),
    );
  }

  Future<void> subcribe({String? email, required BuildContext context}) async {
    if (state.selectedCoachId == null) return;
    if (state.selectedSubcriptionEntity == null) return;
    if (state.selectedSubscriptionPlan == null) return;
    if (state.stateStatus == StateStatus.loading) return;

    try {
      emit(state.copyWith(stateStatus: StateStatus.loading));
      email ??= sl.get<UserRepository>().user!.email;

      final response = await subscriptionRepository.subscribe(
        duration: state.selectedSubcriptionEntity!.durationType,
        subscriptionCategory: state.selectedSubcriptionEntity!,
        coachId: state.selectedCoachId!,
        email: email,
        planId: state.selectedSubscriptionPlan!.id,
      );

      final rootContext = AppRouter.rootNavigatorKey.currentContext!;

      if (response.authorizationUrl != null) {
        if (rootContext.mounted) {
          Navigator.of(rootContext).push(
            MaterialPageRoute(
              builder: (context) {
                return PaystackWebview(
                  authorizationUrl: response.authorizationUrl!,
                  onComplete: (value) {
                    if (value) {
                      context.pushReplacementNamed(
                        SubscriptionPaymentConfirmedScreen.name,
                        queryParameters: {
                          'amount':
                              (state.selectedSubcriptionEntity!.amount)
                                  .toString(),
                          'duration':
                              state
                                  .selectedSubcriptionEntity!
                                  .durationType
                                  .name,
                        },
                      );
                    }
                  },
                );
              },
            ),
          );
        }
      }

      emit(
        state.copyWith(
          paymentInitializationResponse: response,
          stateStatus: StateStatus.success,
        ),
      );
    } catch (e) {
      showErrorMessage(e.toString(), title: "Opps something happened");
      emit(state.copyWith(stateStatus: StateStatus.error));
    }
  }
}
