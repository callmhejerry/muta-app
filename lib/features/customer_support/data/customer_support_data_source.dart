import 'package:muta_app/client/app_client.dart';

import 'customer_support_model.dart';

class CustomerSupportDataSource {
  final AppClient appClient;

  CustomerSupportDataSource({required this.appClient});

  Future<CustomerSupportModel> fetchCustomerSupportInfo() async {
    final response = await appClient.get(path: '/users/customer-support');

    return CustomerSupportModel.fromJson(response['data']['message']);
  }
}
