import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/features/diet/data/datasource/diet_endpoint.dart';
import 'package:muta_app/features/diet/data/dto/diet_response_dto.dart';

class DietRemoteDatasource {
  final AppClient appClient;

  DietRemoteDatasource({required this.appClient});

  Future<List<DietResponseDto>> getAllDiets() async {
    final response = await appClient.get(path: DietEndpoint.getAllDiets);
    return DietResponseDto.toList(response['data']['message']);
  }

  Future<DietResponseDto> getDiet() async {
    final response = await appClient.get(path: DietEndpoint.getDiet);
    return DietResponseDto.fromJson(response['data']['message']);
  }
}
