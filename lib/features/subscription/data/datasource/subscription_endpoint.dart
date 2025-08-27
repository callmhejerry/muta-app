abstract class SubscriptionEndpoint {
  static const subscribe = 'users/subscribe-plan';
  static const redeemPlan = '/users/redeem-plan';
  static const getAllPlans = '/users/get-all-plans';
  static String getPlanById(String id) => '/users/get-plan/$id';
}
