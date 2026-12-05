import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/coach_app/workout_plans/presentation/coach_workout_plans_screen.dart';
import 'package:muta_app/locator.dart';
import 'package:toastification/toastification.dart';

class _MockAppClient extends Mock implements AppClient {}

Map<String, dynamic> _response(List<Map<String, dynamic>> entries) => {
  'data': {'message': entries},
};

void main() {
  late _MockAppClient client;

  setUp(() {
    client = _MockAppClient();
    sl.registerSingleton<AppClient>(client);
  });

  tearDown(() => sl.unregister<AppClient>());

  testWidgets('shares a plan with a selected client and refreshes the list', (
    tester,
  ) async {
    const plansPath = '/workoutplan/coach-workoutplans';
    const assignPath = '/workoutplan/assign-workoutplan';
    var assigned = false;
    when(() => client.get(path: plansPath)).thenAnswer((_) async {
      return _response([
        {
          '_id': 'plan-id',
          'title': 'Strength plan',
          'level': 'beginner',
          'assignedTo': assigned ? ['client-id'] : [],
        },
      ]);
    });
    when(
      () => client.get(path: '/users/get-coach-subscribed-users'),
    ).thenAnswer(
      (_) async => _response([
        {'_id': 'client-id', 'firstName': 'Alex'},
      ]),
    );
    when(
      () => client.post(
        path: assignPath,
        data: any(named: 'data'),
      ),
    ).thenAnswer((_) async => assigned = true);

    await tester.pumpWidget(
      const ToastificationWrapper(
        child: MaterialApp(home: CoachWorkoutPlansScreen()),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('shared with 0'), findsOneWidget);

    await tester.tap(find.byType(PopupMenuButton<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Share with clients'));
    await tester.pumpAndSettle();
    final checkbox = find.widgetWithText(CheckboxListTile, 'Alex');
    expect(tester.widget<CheckboxListTile>(checkbox).value, isFalse);

    await tester.tap(checkbox);
    await tester.pumpAndSettle();
    expect(tester.widget<CheckboxListTile>(checkbox).value, isTrue);

    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();

    final request = verify(
      () => client.post(
        path: assignPath,
        data: captureAny(named: 'data'),
      ),
    );
    request.called(1);
    expect(request.captured.single, {
      'workoutplanId': 'plan-id',
      'userIds': ['client-id'],
    });
    expect(find.text('0 day(s) · beginner · shared with 1'), findsOneWidget);
    expect(find.text('Plan shared with 1 client(s)'), findsOneWidget);
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
  });

  testWidgets('keeps the remaining exercise input after removing a row', (
    tester,
  ) async {
    when(
      () => client.get(path: '/categories/category'),
    ).thenAnswer((_) async => _response([]));
    await tester.binding.setSurfaceSize(const Size(800, 1600));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      const MaterialApp(home: CoachWorkoutPlanEditorScreen()),
    );
    await tester.pumpAndSettle();

    final fields = find.byKey(const ValueKey('text-Exercise'));
    await tester.enterText(fields.first, 'First exercise');
    final addExercise = find.text('Add exercise');
    await tester.ensureVisible(addExercise);
    await tester.tap(addExercise);
    await tester.pumpAndSettle();
    await tester.ensureVisible(fields.last);
    await tester.enterText(fields.last, 'Second exercise');
    await tester.pumpAndSettle();

    final remove = find.widgetWithIcon(IconButton, Icons.close).first;
    await tester.ensureVisible(remove);
    await tester.tap(remove);
    await tester.pumpAndSettle();

    expect(fields, findsOneWidget);
    expect(find.text('Second exercise'), findsOneWidget);
  });
}
