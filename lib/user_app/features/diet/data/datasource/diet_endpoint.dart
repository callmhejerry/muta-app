abstract class DietEndpoint {
  static const getAllDiets = '/diet/get-all-diets';
  static const getDiet = '/diet/get-diet';
  static const recommendedDiets = '/diet/recommended-diets';
  static const activeDiets = '/diet/active-diets';
  static const resetDietPlan = '/diet/reset-diet-action';
  static const joinDietPlan = '/diet/join-diet';

  static const getDietCategories = '/diet/get-diet-categories';

  static const getDietByTitle = '/diet/search-diet-title';
  static String getDietByCategory(String id) =>
      '/diet/search-diet-by-category/$id';
  static const rateDietPlan = '/diet/rate-diet-plan';
  static String getDietMealPlans(String id) => '/diet/get-diet-action/$id';

  static const getCompletedDiets = '/diet/get-completed-diet-plans';
  static const getPopularDietsPlans = '/diets/popular-diets';

  static String markMealAsEaten = '/diet/diet-task';

  static const recommendDietPlan = '/diet/create-coach-recommend-diet';
  static const getCoachRecommendedPlan = '/diet/coach-recommended-diets';
}
