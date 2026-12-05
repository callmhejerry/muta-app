import 'package:muta_app/client/app_client.dart';

import 'coach_plan_models.dart';

class CoachPlansRepository {
  final AppClient appClient;
  CoachPlansRepository({required this.appClient});

  Future<List<CoachPlanSummary>> myPlans() async {
    final response = await appClient.get(
      path: '/workoutplan/coach-workoutplans',
    );
    return (response['data']['message'] as List? ?? [])
        .whereType<Map>()
        .map((e) => CoachPlanSummary.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  CoachPlanDraft draftFor(CoachPlanSummary plan) =>
      CoachPlanDraft.fromJson(plan.raw);

  Future<List<(String id, String title)>> categories() async {
    final response = await appClient.get(path: '/categories/category');
    return (response['data']['message'] as List? ?? [])
        .whereType<Map>()
        .map((e) => (e['_id'].toString(), e['title']?.toString() ?? ''))
        .toList();
  }

  Future<void> save(CoachPlanDraft draft, {List<String>? assignTo}) async {
    final body = {...draft.toJson(), 'assignTo': ?assignTo};
    if (draft.id == null) {
      await appClient.post(path: '/workoutplan/create-workoutplan', data: body);
    } else {
      await appClient.put(
        path: '/workoutplan/update-workoutplan/${draft.id}',
        data: body,
      );
    }
  }

  Future<void> delete(String id) async {
    await appClient.delete(path: '/workoutplan/delete-workoutplan/$id');
  }

  Future<List<CoachClient>> clients() async {
    final response = await appClient.get(
      path: '/users/get-coach-subscribed-users',
    );
    return (response['data']['message'] as List? ?? [])
        .whereType<Map>()
        .map((e) => CoachClient.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  Future<void> assign(String planId, List<String> userIds) async {
    await appClient.post(
      path: '/workoutplan/assign-workoutplan',
      data: {'workoutplanId': planId, 'userIds': userIds},
    );
  }

  /// #3 — clients with no recorded activity for [days] days.
  Future<List<InactiveClient>> inactiveClients({int days = 3}) async {
    final response = await appClient.get(
      path: '/users/inactive-clients',
      queryParameters: {'days': days},
    );
    return (response['data']['message'] as List? ?? [])
        .whereType<Map>()
        .map((e) => InactiveClient.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }
}
