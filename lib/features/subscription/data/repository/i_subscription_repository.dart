import 'package:muta_app/features/coach/domain/entities/coach_entity.dart';
import 'package:muta_app/features/subscription/data/models/coupon_list_response_model.dart';
import 'package:muta_app/features/subscription/data/models/payment_initialization_response.dart';
import 'package:muta_app/features/subscription/data/models/subscription_stat_response_model.dart';
import 'package:muta_app/features/subscription/data/models/verify_gift_dto.dart';
import 'package:muta_app/features/subscription/entities/active_subscriptoin_plan_entity.dart';
import 'package:muta_app/features/subscription/entities/subscription_category_entity.dart';
import 'package:muta_app/features/subscription/entities/subscription_plan_entity.dart';

import '../models/coupon_balance_response_dto.dart';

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
  });

  Future<void> redeemSubscription({required String redeemCode});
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
