import 'package:dio/dio.dart';
import 'package:muta_app/client/app_client.dart';

class FileUploadDatasource {
  final AppClient client;
  FileUploadDatasource({required this.client});

  Future<(String imageUrl, String publicId)> uploadSingleImage({
    required String imageUrl,
  }) async {
    final headers = {'Content-Type': Headers.multipartFormDataContentType};

    final data = {'file': await MultipartFile.fromFile(imageUrl)};

    final response = await client.post(
      path: '/utils/image-upload-single',
      data: FormData.fromMap(data),
      options: Options(headers: headers),
    );

    return (
      response['data']['message']['imageUrl'] as String,
      response['data']['message']['publicId'] as String,
    );
  }
}
