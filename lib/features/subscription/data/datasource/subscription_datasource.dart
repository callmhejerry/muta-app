import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/core/utils/form_validation_mixin.dart';
import 'package:muta_app/features/subscription/data/datasource/subscription_endpoint.dart';
import 'package:muta_app/features/subscription/data/models/active_subcription_response_model.dart';
import 'package:muta_app/features/subscription/data/models/coach_response_model.dart';
import 'package:muta_app/features/subscription/data/models/coupon_balance_response_dto.dart';
import 'package:muta_app/features/subscription/data/models/payment_initialization_response.dart';
import 'package:muta_app/features/subscription/data/models/subscription_response_model.dart';
import 'package:muta_app/features/subscription/data/models/subscription_stat_response_model.dart';
import 'package:muta_app/features/subscription/data/models/verify_gift_dto.dart';

import '../models/coupon_list_response_model.dart';

class SubscriptionDatasource with FormValidationMixin {
  final AppClient appClient;
  SubscriptionDatasource({required this.appClient});

  Future<dynamic> cancelSubscription({required String reason}) async {
    final response = await appClient.put(
      path: SubscriptionEndpoint.cancelSubscriptionPlan,
    );
    return response;
  }

  Future<PaymentInitializationResponse> subcribe({
    required String? coachId,
    required String email,
    required String? recipientEmail,
    required String? recipientPhoneNumber,
    bool isGift = false,
    required num amount,
    required String categoryId,
    required String planId,
    required String duration,
    required String paystackSubscribtionCode,
    required String? recipientName,
  }) async {
    final data = {
      'email': email,
      'amount': amount * 100,
      'planId': planId,
      'duration': duration,
      'isGift': isGift,
      'categoryId': categoryId,
      'coachId': ?coachId,
      'recipientEmail': ?recipientEmail,
      'phoneNumber': ?recipientPhoneNumber,
      'paystackSubscriptionCode': paystackSubscribtionCode,
      'recipientName': ?recipientName,
    };
    final response = await appClient.post(
      path: SubscriptionEndpoint.initializePayment,
      data: data,
    );
    return PaymentInitializationResponse.fromJson(
      response['data']['message']['data'],
    );
  }

  Future<List<SubscriptionResponseModel>> getAllPlans() async {
    final response = await appClient.get(
      path: SubscriptionEndpoint.getAllPlans,
    );
    return SubscriptionResponseModel.fromJsonList(response['data']['message']);
  }

  Future<List<CoachResponseModel>> getAllCoaches({
    bool? isVerified,
    required int page,
    required int limit,
  }) async {
    final response = await appClient.get(
      path: SubscriptionEndpoint.getAllCoaches,
      queryParameters: {'page': page, 'limit': limit},
    );

    return CoachResponseModel.fromList(response['data']['data']);
  }

  Future<ActiveSubcriptionResponseModel?> getActiveSubscription() async {
    final response = await appClient.get(
      path: SubscriptionEndpoint.getActiveSubscription,
    );
    if (response['data']['subscription'] == null) return null;

    return ActiveSubcriptionResponseModel.fromJson(
      response['data']['subscription'],
    );
  }

  Future<dynamic> redeemSubscription({required String redeemCode}) async {
    final data = {'couponCode': redeemCode};
    final response = await appClient.post(
      path: SubscriptionEndpoint.redeemPlan,
      data: data,
    );

    return response;
  }

  String? isPhoneNumber(String? phoneNumber) {
    if (validateNigerianPhoneNumber(phoneNumber) == null) return phoneNumber;
    return null;
  }

  String? isEmail(String? email) {
    if (validateEmail(email) == null) return email;
    return null;
  }

  Future<VerifyGiftDto> verifyGiftDto({
    required String paystackReferenceId,
  }) async {
    final response = await appClient.get(
      path: SubscriptionEndpoint.verifyGiftPayment(paystackReferenceId),
    );
    return VerifyGiftDto.fromJson(response['data']['message']);
  }

  Future<CouponListResponseModel> getCouponList() async {
    final response = await appClient.get(
      path: SubscriptionEndpoint.getCouponList,
    );
    return CouponListResponseModel.fromJson(response["data"]["message"]);
  }

  Future<CouponBalanceResponseDTO> getCouponBalance() async {
    final response = await appClient.get(
      path: SubscriptionEndpoint.getCouponBalance,
    );
    return CouponBalanceResponseDTO.fromJson(response["data"]["message"]);
  }

  Future<SubscriptionStatResponseModel> getSubscriptionStat() async {
    final response = await appClient.get(path: '/users/get-subscription-stats');
    return SubscriptionStatResponseModel.fromJson(response['data']['message']);
  }
}
