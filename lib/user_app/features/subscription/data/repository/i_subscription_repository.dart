import 'package:muta_app/shared_features/coach/domain/entities/coach_entity.dart';

import '../../entities/active_subscriptoin_plan_entity.dart';
import '../../entities/subscription_category_entity.dart';
import '../../entities/subscription_plan_entity.dart';
import '../models/coupon_balance_response_dto.dart';
import '../models/coupon_list_response_model.dart';
import '../models/payment_initialization_response.dart';
import '../models/subscription_stat_response_model.dart';
import '../models/verify_gift_dto.dart';

abstract interface class ISubscriptionRepository {
  Future<SubscriptionPlanEntity> getSubscriptionPlans();
  Future<PaymentInitializationResponse> giftUser({
    required SubscriptionCategoryEntity subscriptionCategory,
    required String giverEmail,
    required String recipientEmail,
    required String recipientPhoneNumber,
    required String recipientName,
    required String planId,
    required SubscriptionCategoryDurationType duration,
    required String? giftMessage,
  });

  /// [confirmQueue]: the user already has Premium and agreed that the gift
  /// is added after/on top of it (#13).
  Future<void> redeemSubscription({
    required String redeemCode,
    required String coachId,
    bool confirmQueue = false,
  });
  Future<ActiveSubscriptoinPlanEntity?> getActiveSubscription();
  Future<bool> cancelSubscription({required String reason});

  Future<List<CoachEntity>> getCoaches({int page = 1, int limit = 12});

  Future<PaymentInitializationResponse> subscribe({
    required SubscriptionCategoryEntity subscriptionCategory,
    required String coachId,
    required String email,
    required SubscriptionCategoryDurationType duration,
    required String planId,
  });

  Future<VerifyGiftDto> verifyGiftPayment({required String paystackReference});

  Future<CouponBalanceResponseDTO> getCouponBalance();
  Future<CouponListResponseModel> getCouponList();
  Future<SubscriptionStatResponseModel> getSubscriptionStats();
}
