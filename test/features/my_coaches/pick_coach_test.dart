import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/user_app/features/my_coaches/bloc/my_coaches_cubit.dart';
import 'package:muta_app/user_app/features/my_coaches/bloc/pick_coach_cubit.dart';
import 'package:muta_app/user_app/features/my_coaches/data/my_coach_model.dart';
import 'package:muta_app/user_app/features/my_coaches/data/my_coaches_repository.dart';
import 'package:muta_app/user_app/features/my_coaches/presentation/my_coaches_screen.dart';

class _MockRepository extends Mock implements MyCoachesRepository {}

const _current = MyCoachModel(id: 'current', firstName: 'Current Coach');
const _available = MyCoachModel(id: 'available', firstName: 'Available Coach');

void main() {
  blocTest<PickCoachCubit, PickCoachState>(
    'emits the load error and excludes existing coaches after retry',
    build: () {
      var calls = 0;
      return PickCoachCubit(() async {
        if (++calls == 1) throw StateError('Unable to load coaches');
        return [_current, _available];
      }, {'current'});
    },
    act: (cubit) async {
      await cubit.load();
      await cubit.load();
    },
    expect: () => [
      const PickCoachState(),
      const PickCoachState(
        status: StateStatus.error,
        errorMessage: 'Bad state: Unable to load coaches',
      ),
      const PickCoachState(),
      const PickCoachState(status: StateStatus.success, coaches: [_available]),
    ],
  );

  testWidgets('retries from the coach picker and shows available coaches', (
    tester,
  ) async {
    final repository = _MockRepository();
    when(() => repository.getMyCoaches()).thenAnswer(
      (_) async => const MyCoachesResult(
        coaches: [_current],
        isPremium: true,
        maxCoaches: 3,
      ),
    );
    var calls = 0;
    when(() => repository.getVerifiedCoaches()).thenAnswer((_) async {
      if (++calls == 1) throw StateError('Unable to load coaches');
      return [_current, _available];
    });

    await tester.pumpWidget(
      BlocProvider(
        create: (_) => MyCoachesCubit(repository: repository)..load(),
        child: const MaterialApp(home: MyCoachesScreen()),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add another coach'));
    await tester.pumpAndSettle();
    expect(find.text('Choose a coach'), findsOneWidget);
    expect(find.text('Bad state: Unable to load coaches'), findsOneWidget);

    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(find.text('Available Coach'), findsOneWidget);
    expect(find.text('Current Coach'), findsNothing);
    verify(() => repository.getVerifiedCoaches()).called(2);
  });
}
