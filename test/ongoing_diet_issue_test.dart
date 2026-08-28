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
import 'package:muta_app/user_app/features/diet/domain/entities/daily_meal_breakdown_entity.dart';
import 'package:muta_app/user_app/features/diet/presentation/screens/diet_screen.dart';

class MockDietScreenBloc extends Mock implements DietScreenBloc {}

void main() {
  testWidgets('OngoingDietPlanSecion loading and success states', (
    WidgetTester tester,
  ) async {
    final mockBloc = MockDietScreenBloc();

    DietScreenBlocState makeState(
      StateStatus ongoingStatus,
      List<ActiveDietPlanEntity>? data,
    ) {
      return DietScreenBlocState(
        mode: BrowseMode(
          currentKey: const FeedKey(DietFeedKind.all, SortOrder.des),
          feeds: {
            const FeedKey(
              DietFeedKind.all,
              SortOrder.des,
            ): PagingCache<DietPlanEntity>(
              status: StateStatus.success,
              items: [],
            ),
          },
        ),
        ongoing: Loadable<List<ActiveDietPlanEntity>>(
          status: ongoingStatus,
          data: data,
        ),
        categories: const Loadable<List<DietCategoryEntity>>(
          status: StateStatus.success,
          data: [],
        ),
        lastBrowse: const BrowseMode(
          currentKey: FeedKey(DietFeedKind.all, SortOrder.des),
          feeds: {},
        ),
      );
    }

    when(() => mockBloc.stream).thenAnswer((_) => Stream.empty());
    when(() => mockBloc.loadDietScreen()).thenAnswer((_) async {});
    when(() => mockBloc.close()).thenAnswer((_) async {});

    // TEST LOADING
    when(() => mockBloc.state).thenReturn(makeState(StateStatus.loading, null));

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: BlocProvider<DietScreenBloc>.value(
            value: mockBloc,
            child: const DietScreen(),
          ),
        ),
      ),
    );

    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byType(DietScreen), findsOneWidget);

    // TEST SUCCESS
    final activeDiet = ActiveDietPlanEntity(
      status: 'active',
      startTime: DateTime.now(),
      endTime: DateTime.now(),
      totalUsers: 1,
      totalRating: 5,
      dietPlan: DietPlanEntity(
        id: '1',
        planDescription: 'desc',
        planTitle: 'title',
        image: 'img',
        rating: 5,
        users: 1,
        calories: 1000,
        category: const DietCategoryEntity(id: 'c1', title: 'cat'),
        days: 1,
        tags: [],
        organizedMealPlans: [],
      ),
      daysCompleted: 1,
      mealPlans: [
        DailyMealBreakdownEntity(
          id: '1',
          dayLabel: 't',
          dayNumber: 1,
          date: DateTime.now(),
          meals: [],
        ),
      ],
    );

    when(
      () => mockBloc.state,
    ).thenReturn(makeState(StateStatus.success, [activeDiet]));

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: BlocProvider<DietScreenBloc>.value(
            value: mockBloc,
            child: const DietScreen(),
          ),
        ),
      ),
    );

    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byType(DietScreen), findsOneWidget);
  });
}
