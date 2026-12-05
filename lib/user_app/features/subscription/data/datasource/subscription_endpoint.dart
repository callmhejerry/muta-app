abstract class SubscriptionEndpoint {
  static const subscribe = 'users/subscribe-plan';
  static const redeemPlan = '/users/redeem-plan';
  static const getAllPlans = '/users/get-all-plans';
  static String getPlanById(String id) => '/users/get-plan/$id';
  static const getAllCoaches = '/users/get-verified-coaches';
  static const initializePayment = '/utils/initialize-payment';
  static const getActiveSubscription = "/users/get-subscription-status";
  static const cancelSubscriptionPlan = "/users/cancel-plan";

  static String verifyGiftPayment(String paystackReference) =>
      '/utils/verify-reference/$paystackReference';
  static const getCouponBalance = "/users/coupon-balance";
  static const getCouponList = "/users/my-coupons";
  static const giftOverview = "/users/gift-overview";
}
