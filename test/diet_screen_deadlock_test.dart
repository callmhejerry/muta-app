import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:muta_app/user_app/features/diet/presentation/screens/diet_screen.dart';
import 'package:muta_app/user_app/features/diet/bloc/diet_screen_bloc/diet_screen_bloc.dart';
import 'package:muta_app/user_app/features/diet/bloc/diet_screen_bloc/diet_screen_state_m.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mocktail/mocktail.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/enums/sort_order.dart';
import 'package:muta_app/core/utils/feed_key.dart';
import 'package:muta_app/core/utils/load_wrappers.dart';
import 'package:muta_app/user_app/features/diet/domain/entities/diet_plan_entity.dart';

class MockDietScreenBloc extends Mock implements DietScreenBloc {}

void main() {
  testWidgets('DietScreen deadlock test', (WidgetTester tester) async {
    final mockBloc = MockDietScreenBloc();

    when(() => mockBloc.state).thenReturn(
      DietScreenBlocState(
        ongoing: const Loadable(status: StateStatus.initial, data: []),
        categories: const Loadable(status: StateStatus.initial, data: []),
        lastBrowse: const BrowseMode(
          currentKey: FeedKey(DietFeedKind.all, SortOrder.des),
          feeds: {},
        ),
        mode: BrowseMode(
          currentKey: const FeedKey(DietFeedKind.all, SortOrder.des),
          feeds: {
            const FeedKey(
              DietFeedKind.all,
              SortOrder.des,
            ): PagingCache<DietPlanEntity>(
              status: StateStatus.loading,
              items: [],
            ),
          },
        ),
      ),
    );
    when(() => mockBloc.stream).thenAnswer((_) => Stream.empty());
    when(() => mockBloc.loadDietScreen()).thenAnswer((_) async {});
    when(() => mockBloc.close()).thenAnswer((_) async {});

    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider<DietScreenBloc>.value(
          value: mockBloc,
          child: const DietScreen(),
        ),
      ),
    );

    await tester.pump(const Duration(seconds: 1));

    expect(find.byType(DietScreen), findsOneWidget);
  });
}
