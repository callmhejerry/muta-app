import 'package:muta_app/client/app_client.dart';

import 'my_coach_model.dart';

abstract class MyCoachesEndpoint {
  static const myCoaches = '/users/my-coaches';
  static const addCoach = '/users/add-coach';
  static String removeCoach(String coachId) => '/users/remove-coach/$coachId';
  static const verifiedCoaches = '/users/get-verified-coaches';
}

class MyCoachesRepository {
  final AppClient appClient;
  MyCoachesRepository({required this.appClient});

  Future<MyCoachesResult> getMyCoaches() async {
    final response = await appClient.get(path: MyCoachesEndpoint.myCoaches);
    final data = response['data'] as Map<String, dynamic>;
    return MyCoachesResult(
      coaches: (data['message'] as List? ?? [])
          .whereType<Map>()
          .map((e) => MyCoachModel.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
      isPremium: data['isPremium'] == true,
      maxCoaches: (data['maxCoaches'] as num?)?.toInt() ?? 3,
    );
  }

  /// Returns the chat room id with the coach.
  Future<String?> addCoach(String coachId) async {
    final response = await appClient.post(
      path: MyCoachesEndpoint.addCoach,
      data: {'coachId': coachId},
    );
    return response['data']?['chatRoomId']?.toString();
  }

  Future<void> removeCoach(String coachId) async {
    await appClient.delete(path: MyCoachesEndpoint.removeCoach(coachId));
  }

  Future<List<MyCoachModel>> getVerifiedCoaches({
    int page = 1,
    int limit = 30,
  }) async {
    final response = await appClient.get(
      path: MyCoachesEndpoint.verifiedCoaches,
      queryParameters: {'page': page, 'limit': limit},
    );
    return (response['data']?['data'] as List? ?? [])
        .whereType<Map>()
        .map((e) => MyCoachModel.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }
}
