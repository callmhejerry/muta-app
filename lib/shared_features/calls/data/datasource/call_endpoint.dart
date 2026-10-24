abstract class CallEndpoint {
  static const initiateCall = '/calls/initiate-call';
  static const endCall = '/calls/end-call';
  static const declineCall = '/calls/reject-call';
  static const acceptCall = '/calls/receive-call';
  static const missCall = '/calls/miss-call';
  static const updateCallStatus = '/calls/update-status';
  static String getCallHistory = '/calls/get-user-call-logs';
  static const missedCalls = '/calls/get-user-missed-calls';
  static const markCallsAsRead = "/calls/mark-call-as-read";
  static const scheduleCall = '/calls/schedule-call';
  static const getAllScheduledCalls = '/calls/get-scheduled-calls';
  static const getAgoraToken = "/calls/generate-join-token";
  static String getScheduledCallById(String id) =>
      "/calls/get-scheduled-call/$id";
  static String updateScheduledCall(String id) =>
      "/calls/update-scheduled-call/$id";
  static String deleteScheduledCall(String id) =>
      "/calls/delete-scheduled-call/$id";
}
