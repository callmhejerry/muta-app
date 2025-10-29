abstract class CallEndpoint {
  static const initiateCall = '/calls/initiate-call';
  static const endCall = '/calls/end-call';
  static const declineCall = '/calls/reject-call';
  static const acceptCall = '/calls/receive-call';
  static const missCall = '/calls/miss-call';
  static const updateCallStatus = '/calls/update-status';
  static String getCallHistory = '/calls/get-user-call-logs';
  static const missedCalls = '/calls/get-user-missed-calls';
  static const markCallsAsRead = "/calls/mark-call-as-read/{callId}";
}
