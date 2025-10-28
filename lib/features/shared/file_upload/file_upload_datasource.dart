import 'package:dio/dio.dart';
import 'package:muta_app/client/app_client.dart';

class FileUploadDatasource {
  final AppClient client;
  FileUploadDatasource({required this.client});

  Future<(String imageUrl, String publicId)> uploadSingleImage({
    required String imageUrl,
    void Function(int, int)? onSendProgress,
  }) async {
    final headers = {
      'Content-Type': Headers.multipartFormDataContentType,
      Headers.acceptHeader: Headers.jsonContentType,
    };

    final data = {'file': await MultipartFile.fromFile(imageUrl)};

    final response = await client.post(
      path: '/utils/image-upload-single',
      data: FormData.fromMap(data),
      options: Options(headers: headers),
      onSendProgress: onSendProgress,
    );

    return (
      response['data']['message']['imageUrl'] as String,
      response['data']['message']['publicId'] as String,
    );
  }

  Future<(String fileUrl, String publicId)> uploadDocument({
    required String imageUrl,
    void Function(int, int)? onSendProgress,
  }) async {
    final headers = {
      'Content-Type': Headers.multipartFormDataContentType,
      Headers.acceptHeader: Headers.jsonContentType,
    };

    final data = {'file': await MultipartFile.fromFile(imageUrl)};

    final response = await client.post(
      path: '/utils/document-upload',
      data: FormData.fromMap(data),
      options: Options(headers: headers),
      onSendProgress: onSendProgress,
    );

    return (
      response['data']['message']['imageUrl'] as String,
      response['data']['message']['publicId'] as String,
    );
  }
}
