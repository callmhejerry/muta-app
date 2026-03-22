abstract class WorkoutPlanEndpoint {
  static const getAllWorkoutPlan = '/workoutplan/get-all-workoutplans';
  static const joinWorkoutPlan = '/workoutplan/join-workoutplan';
  static String getWorkoutPlanAction(String id) =>
      '/workoutplan/get-workoutplan-action/$id';
  static const markWorkoutPlanAsDone = '/workoutplan/workoutplan-task';
  static const resetWorkoutPlan = '/workoutplan/reset-workoutplan-action';
  static const getActiveWorkoutplan = '/workoutplan/active-workoutplans';

  static const completedWorkoutPlans = '/workoutplan/completed-workoutplans';

  static const popularWorkoutPlans = '/workoutplan/popular-workoutplans';

  static const getRecommendedWorkoutPlans =
      '/workoutplan/recommended-workoutplans';
  static String rateWorkoutPlan(String workoutPlanId) =>
      '/workoutplan/rate-workoutplan/$workoutPlanId';

  static const resetWorkoutPlanAction = '/workoutplan/reset-workoutplan-action';
  static const getWorkoutCategories = '/categories/category';
  static const searchWorkoutPlan = "/workoutplan/search-workoutplan-title";
  static const getWorkoutPlansByCategory =
      '/workoutplan/get-workoutplan-by-category';
  static const recommendWorkoutPlan =
      "/workoutplan/create-coach-recommend-workoutplan";
  static const getCoachRecommendedWorkoutplans =
      "/workoutplan/coach-recommended-workoutplans";
}
