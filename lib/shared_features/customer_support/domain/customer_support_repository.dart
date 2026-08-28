import 'package:muta_app/shared_features/customer_support/data/customer_support_data_source.dart';
import 'package:muta_app/shared_features/customer_support/data/customer_support_model.dart';

class CustomerSupportRepository {
  final CustomerSupportDataSource dataSource;

  CustomerSupportRepository({required this.dataSource});

  Future<CustomerSupportModel> getCustomerSupportInfo() async {
    return await dataSource.fetchCustomerSupportInfo();
  }
}
