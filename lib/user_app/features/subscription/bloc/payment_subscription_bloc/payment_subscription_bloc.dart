import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/shared_features/paystack/paystack_webview.dart';
import 'package:muta_app/user_app/features/subscription/entities/subscription_plan_entity.dart';
import 'package:muta_app/user_app/features/user_profile/domain/repositories/user_repository.dart';
import 'package:muta_app/locator.dart';
import 'package:muta_app/core/router/router.dart';
import 'package:muta_app/user_app/route/user_app_route.dart';

import '../../data/repository/i_subscription_repository.dart';
import '../../entities/subscription_category_entity.dart';
import '../../presentation/routes/subscription_route.dart';
import 'payment_subscription_state.dart';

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

  Future<void> redeemSubscription(String couponCode, String coachId) async {
    if (state.stateStatus == .loading) return;
    emit(state.copyWith(stateStatus: .loading));
    try {
      await subscriptionRepository.redeemSubscription(
        redeemCode: couponCode,
        coachId: coachId,
      );
      emit(state.copyWith(stateStatus: .success));
    } catch (e, s) {
      showErrorMessage(e.toString(), stackTrace: s, error: e);
      emit(state.copyWith(stateStatus: .error));
    }
  }

  Future<void> subcribe({required BuildContext context}) async {
    if (state.selectedCoachId == null) return;
    if (state.selectedSubcriptionEntity == null) return;
    if (state.selectedSubscriptionPlan == null) return;
    if (state.stateStatus == StateStatus.loading) return;

    try {
      emit(state.copyWith(stateStatus: StateStatus.loading));
      final email = sl.get<IUserRepository>().user!.email;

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
          _navigate(
            paystackReference: response.reference,
            context: context,
            isGift: false,
            recipientEmail: null,
            authorizationUrl: response.authorizationUrl!,
          );
        }
      }

      emit(
        state.copyWith(
          paymentInitializationResponse: response,
          stateStatus: StateStatus.success,
        ),
      );
    } catch (e, stackTrace) {
      showErrorMessage(
        e.toString(),
        title: "Opps something happened",
        error: e,
        stackTrace: stackTrace,
      );
      emit(state.copyWith(stateStatus: StateStatus.error));
    }
  }

  Future<void> gift({
    required String email,
    required String phoneNumber,
    required String name,
    required BuildContext context,
    required String? giftMessage,
  }) async {
    if (state.selectedSubcriptionEntity == null) return;
    if (state.selectedSubscriptionPlan == null) return;
    if (state.stateStatus == StateStatus.loading) return;

    try {
      emit(state.copyWith(stateStatus: StateStatus.loading));

      final giver = sl.get<IUserRepository>().user!.email;

      final response = await subscriptionRepository.giftUser(
        giftMessage: giftMessage,
        duration: state.selectedSubcriptionEntity!.durationType,
        subscriptionCategory: state.selectedSubcriptionEntity!,
        giverEmail: giver,
        recipientEmail: email,
        recipientName: name,
        recipientPhoneNumber: phoneNumber,
        planId: state.selectedSubscriptionPlan!.id,
      );

      final rootContext = userAppNavigatorKey.currentContext!;

      if (response.authorizationUrl != null) {
        if (rootContext.mounted) {
          _navigate(
            paystackReference: response.reference,
            isGift: true,
            recipientEmail: email,
            context: context,
            authorizationUrl: response.authorizationUrl!,
          );
        }
      }

      emit(
        state.copyWith(
          paymentInitializationResponse: response,
          stateStatus: StateStatus.success,
        ),
      );
    } catch (e, stackTrace) {
      showErrorMessage(
        e.toString(),
        title: "Opps something happened",
        error: e,
        stackTrace: stackTrace,
      );
      emit(state.copyWith(stateStatus: StateStatus.error));
    }
  }

  void _navigate({
    required BuildContext context,
    required String authorizationUrl,
    required String? paystackReference,
    required bool isGift,
    required String? recipientEmail,
  }) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) {
          return PaystackWebview(
            authorizationUrl: authorizationUrl,
            onComplete: (value) {
              if (value) {
                SubscriptionPaymentConfirmedRoute(
                  paystackReference: paystackReference,
                  isGift: isGift.toString(),
                  recipientEmail: recipientEmail,
                  amount: (state.selectedSubcriptionEntity!.amount).toString(),
                  duration: state.selectedSubcriptionEntity!.durationType.name,
                ).replace(context);
              }
            },
          );
        },
      ),
    );
  }
}
