import 'package:muta_app/shared_features/coach/domain/entities/coach_entity.dart';

import '../../entities/active_subscriptoin_plan_entity.dart';
import '../../entities/subscription_category_entity.dart';
import '../../entities/subscription_plan_entity.dart';
import '../datasource/subscription_datasource.dart';
import '../models/coupon_balance_response_dto.dart';
import '../models/coupon_list_response_model.dart';
import '../models/payment_initialization_response.dart';
import '../models/subscription_stat_response_model.dart';
import '../models/verify_gift_dto.dart';
import 'i_subscription_repository.dart';

class SubscriptionRepository implements ISubscriptionRepository {
  SubscriptionDatasource subscriptionDatasource;

  SubscriptionRepository({required this.subscriptionDatasource});

  @override
  Future<bool> cancelSubscription({required String reason}) async {
    await subscriptionDatasource.cancelSubscription(reason: reason);
    return true;
  }

  @override
  Future<ActiveSubscriptoinPlanEntity?> getActiveSubscription() async {
    final response = await subscriptionDatasource.getActiveSubscription();
    if (response == null) return null;
    return response.toSubscriptionEntity();
  }

  @override
  Future<SubscriptionPlanEntity> getSubscriptionPlans() async {
    final subscriptionPlan = await subscriptionDatasource.getAllPlans();
    return subscriptionPlan.first.toSubscriptionPlanEntity();
  }

  @override
  Future<PaymentInitializationResponse> giftUser({
    required SubscriptionCategoryEntity subscriptionCategory,
    required String giverEmail,
    required String recipientEmail,
    required String recipientPhoneNumber,
    required String recipientName,
    required String planId,
    required SubscriptionCategoryDurationType duration,
    required String? giftMessage,
  }) async {
    final response = await subscriptionDatasource.subcribe(
      coachId: null,
      email: giverEmail,
      recipientEmail: recipientEmail,
      recipientName: recipientName,
      recipientPhoneNumber: recipientPhoneNumber,
      amount: subscriptionCategory.amount,
      categoryId: subscriptionCategory.id,
      planId: planId,
      duration: duration.name,
      giftMessage: giftMessage,
      paystackSubscribtionCode: subscriptionCategory.paystackSubscriptionCode,
      isGift: true,
    );

    return response;
  }

  @override
  Future<PaymentInitializationResponse> subscribe({
    required SubscriptionCategoryEntity subscriptionCategory,
    required String email,
    required String coachId,
    required String planId,
    required SubscriptionCategoryDurationType duration,
  }) async {
    return subscriptionDatasource.subcribe(
      coachId: coachId,
      email: email,
      duration: duration.name,
      amount: subscriptionCategory.amount,
      categoryId: subscriptionCategory.id,
      planId: planId,
      recipientEmail: null,
      recipientName: null,
      recipientPhoneNumber: null,
      isGift: false,
      giftMessage: null,
      paystackSubscribtionCode: subscriptionCategory.paystackSubscriptionCode,
    );
  }

  @override
  Future<List<CoachEntity>> getCoaches({int page = 1, int limit = 12}) async {
    final response = await subscriptionDatasource.getAllCoaches(
      limit: limit,
      page: page,
    );

    return response.map((response) {
      return CoachEntity(
        firstName: response.firstName ?? "",
        gender: response.gender,
        id: response.id,
        image: response.image,
        lastName: response.lastName ?? '',
        location: response.location ?? '',
        specialties: response.specialty,
        yoe: response.yearsOfExperience,
        isVerified: response.isCoachVerified,
      );
    }).toList();
  }

  @override
  Future<void> redeemSubscription({
    required String redeemCode,
    required String coachId,
    bool confirmQueue = false,
  }) {
    return subscriptionDatasource.redeemSubscription(
      redeemCode: redeemCode,
      coachId: coachId,
      confirmQueue: confirmQueue,
    );
  }

  @override
  Future<VerifyGiftDto> verifyGiftPayment({required String paystackReference}) {
    return subscriptionDatasource.verifyGiftDto(
      paystackReferenceId: paystackReference,
    );
  }

  @override
  Future<CouponBalanceResponseDTO> getCouponBalance() {
    return subscriptionDatasource.getCouponBalance();
  }

  @override
  Future<CouponListResponseModel> getCouponList() async {
    return subscriptionDatasource.getCouponList();
  }

  @override
  Future<SubscriptionStatResponseModel> getSubscriptionStats() {
    return subscriptionDatasource.getSubscriptionStat();
  }
}
