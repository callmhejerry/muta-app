import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/user_app/features/analysis/data/datasource/analysis_endpoint.dart';
import 'package:muta_app/user_app/features/analysis/data/model/sleep_log_response_model.dart';
import 'package:muta_app/user_app/features/analysis/data/model/water_intake_log_response_model.dart';
import 'package:muta_app/user_app/features/analysis/data/model/weight_trend_response_model.dart';

class AnalysisDatasource {
  final AppClient appClient;
  AnalysisDatasource({required this.appClient});

  Future<dynamic> logSleep({required int sleepHours}) async {
    final data = {'hours': sleepHours};

    final response = await appClient.put(
      path: AnalysisEndpoint.logSleepHours,
      data: data,
    );
    return response;
  }

  Future<List<SleepLogResponseModel>> getSleepLogs() async {
    final response = await appClient.get(path: AnalysisEndpoint.getSleepLogs);
    return SleepLogResponseModel.toList(response['data']['message']);
  }

  Future<dynamic> logWaterIntake({required num waterIntake}) async {
    final data = {'litres': waterIntake};
    final response = await appClient.put(
      path: AnalysisEndpoint.logWaterInTake,
      data: data,
    );
    return response;
  }

  Future<WaterIntakeLogResponseModel?> getWaterIntakeLog() async {
    final response = await appClient.get(path: AnalysisEndpoint.getWaterLogs);

    if (response['data']['message'] == null) return null;

    return WaterIntakeLogResponseModel.fromJson(response['data']['message']);
  }

  Future<List<String>> getWeightImprovementTips() async {
    final response = await appClient.get(
      path: AnalysisEndpoint.getWeightImmprovementTips,
    );
    final tips = (response['data']['message'] as List).cast<String>();
    return tips;
  }

  Future<double?> getWeightLoss() async {
    final response = await appClient.get(path: AnalysisEndpoint.getWeightLoss);
    return response['data']['message']?.toDouble();
  }

  /// Method to get weight trend analysis
  /// Returns a [WeightTrendResponse] containing the analysis data
  /// [range] can be in ["e.g. 1W, 1M, 6M, 1Y, ALL"]
  Future<WeightTrendResponse> getWeightTrend({String range = "1M"}) async {
    final response = await appClient.get(
      path: AnalysisEndpoint.getWeightTrend,
      queryParameters: {'range': range},
    );
    return WeightTrendResponse.fromJson(response['data']);
  }
}
