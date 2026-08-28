import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mocktail/mocktail.dart';
import 'package:muta_app/core/enums/sort_order.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/utils/feed_key.dart';
import 'package:muta_app/core/utils/load_wrappers.dart';
import 'package:muta_app/user_app/features/diet/bloc/diet_screen_bloc/diet_screen_bloc.dart';
import 'package:muta_app/user_app/features/diet/bloc/diet_screen_bloc/diet_screen_state_m.dart';
import 'package:muta_app/user_app/features/diet/domain/entities/active_diet_plan_entity.dart';
import 'package:muta_app/user_app/features/diet/domain/entities/diet_category_entity.dart';
import 'package:muta_app/user_app/features/diet/domain/entities/diet_plan_entity.dart';
import 'package:muta_app/user_app/features/diet/presentation/screens/diet_screen.dart';

class MockDietScreenBloc extends Mock implements DietScreenBloc {}

void main() {
  testWidgets('DietScreen renders correctly without deadlock', (
    WidgetTester tester,
  ) async {
    final mockBloc = MockDietScreenBloc();

    // Create a mock state
    final mockState = DietScreenBlocState(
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
      ongoing: const Loadable<List<ActiveDietPlanEntity>>(
        status: StateStatus.loading,
      ),
      categories: const Loadable<List<DietCategoryEntity>>(
        status: StateStatus.loading,
      ),
      lastBrowse: const BrowseMode(
        currentKey: FeedKey(DietFeedKind.all, SortOrder.des),
        feeds: {},
      ),
    );

    when(() => mockBloc.state).thenReturn(mockState);
    when(() => mockBloc.stream).thenAnswer((_) => Stream.value(mockState));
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

    // Pump frames to allow animations and layouts to settle
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(seconds: 1));
    }

    expect(find.byType(DietScreen), findsOneWidget);
    expect(find.text('Diet Plans'), findsWidgets);
  });
}
