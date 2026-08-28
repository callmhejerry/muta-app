abstract class ChallengeEndpoint {
  static const getAllChallenge = '/challenge/get-all-challenges';
  static const getChallegeById = '/challenge/get-challenge';
  static const joinChallenge = '/challenge/join-challenge';
  static const getDailyChallenge = '/challenge/get-daily-challenge';
  static const getWeeklyChallenge = '/challenge/get-weekly-challenge';
  static const markChallengeTaskAsCompeleted = '/challenge/challenge-task';
  static String getChallengeInfo(String id) =>
      '/challenge/get-challenge-action/$id';
}
