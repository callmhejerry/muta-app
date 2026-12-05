import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:muta_app/client/app_client.dart';
import 'package:muta_app/user_app/features/home/blocs/quick_insights_cubit/quick_insights_cubit.dart';
import 'package:muta_app/user_app/features/home/data/repositories/quick_insights_repository.dart';
import 'package:muta_app/user_app/features/home/domain/entities/quick_insight.dart';
import 'package:muta_app/user_app/features/home/presentation/widgets/quick_insights_section.dart';

class _MockAppClient extends Mock implements AppClient {}

const _insight = QuickInsight(
  key: 'water',
  title: 'Water',
  value: '3 glasses',
  message: 'Log a glass',
  status: 'ok',
  progress: 30,
  actionType: 'log_water',
  actionLabel: 'Log',
);

void main() {
  final original = Completer<(String, List<QuickInsight>)>();
  blocTest<QuickInsightsCubit, QuickInsightsState>(
    'ignores an earlier request that finishes after the refresh',
    build: () {
      var calls = 0;
      return QuickInsightsCubit(() {
        if (++calls == 1) return original.future;
        return Future.value(('New', [_insight]));
      });
    },
    act: (cubit) async {
      final firstLoad = cubit.load();
      await cubit.load();
      original.complete(('Old', [_insight]));
      await firstLoad;
    },
    expect: () => [
      const QuickInsightsState(headline: 'New', insights: [_insight]),
    ],
  );

  test('quick insights repository parses the headline and actions', () async {
    final client = _MockAppClient();
    when(() => client.get(path: '/users/quick-stats')).thenAnswer(
      (_) async => {
        'data': {
          'message': {
            'headline': 'Hydration',
            'insights': [
              {
                'key': 'water',
                'title': 'Water',
                'value': '3 glasses',
                'message': 'Log a glass',
                'progress': 30,
                'action': {'type': 'log_water', 'label': 'Log'},
              },
            ],
          },
        },
      },
    );

    final (headline, insights) = await QuickInsightsRepository(client).load();
    expect(headline, 'Hydration');
    expect(insights, [_insight]);
  });

  testWidgets('updates the visible insights when refreshed', (tester) async {
    var calls = 0;
    final cubit = QuickInsightsCubit(() async {
      return (
        ++calls == 1 ? 'Original insights' : 'Updated insights',
        [_insight],
      );
    });
    addTearDown(cubit.close);
    await tester.pumpWidget(
      BlocProvider.value(
        value: cubit,
        child: const MaterialApp(home: Scaffold(body: QuickInsightsSection())),
      ),
    );
    await cubit.load();
    await tester.pumpAndSettle();
    expect(find.text('Original insights'), findsOneWidget);

    await cubit.load();
    await tester.pumpAndSettle();
    expect(find.text('Original insights'), findsNothing);
    expect(find.text('Updated insights'), findsOneWidget);
  });
}
