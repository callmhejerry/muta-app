abstract interface class IAnalysisrepository {
  Future<bool> logSleepHours({required int sleepHours});
  Future<bool> logWaterInTake({required num waterQuantityInLitres});
  Future<bool> logHeightAndWeight({
    required num weightInKg,
    required num heightInFeet,
  });
  Future<bool> updateWeight({required num weightInKg});
  Future<int> getCompletedDietPlans();
  Future<int> getCompletedWorkoutPlans();
  Future<int> getWaterInTake();
  Future<double> getBmi();
  Future<double> getCurrentWeight();
  Future<double> getWeightLoss();

  Future<List<String>> getWeightImprovementTips();
}
