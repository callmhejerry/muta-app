abstract class Constants {
  static const dietPlanAndroidNotificationChannelId = 'DIET_PLAN';
  static const dietPlanAndroidNotificationChannelDescription = 'Diet plan';

  static const scheduleCallNotificationChannelId = "SCHEDULED_CALL";
  static const scheduleCallNotificationChannelDescription = "Schedule calls";

  static const agoraAppId = "2e4669b0358f425e972cfde49ac1d8d1";
  static const acceptedCallKey = "ACCEPTED_CALL";

  static String forumLastSavedMessageKey(String forumId) =>
      "last_saved_forum_message_$forumId";

  static String privateChatLastSavedMessageKey(String chatId) =>
      'last_private_chat_message_$chatId';
  static const paystackPubKey =
      'pk_test_16d87474868d34c1067978c800613f2696a1559a';
}
