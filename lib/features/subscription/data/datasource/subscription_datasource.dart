import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/features/subscription/data/datasource/subscription_endpoint.dart';
import 'package:muta_app/features/subscription/data/models/subscription_response_model.dart';

class SubscriptionDatasource {
  final AppClient appClient;
  SubscriptionDatasource({required this.appClient});

  Future<dynamic> subcribe() async {}
  Future<List<SubscriptionResponseModel>> getAllPlans() async {
    final response = await appClient.get(
      path: SubscriptionEndpoint.getAllPlans,
    );
    return SubscriptionResponseModel.fromJsonList(response['data']['message']);
  }
}
