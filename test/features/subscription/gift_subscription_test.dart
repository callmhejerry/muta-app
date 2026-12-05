import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:muta_app/locator.dart';
import 'package:muta_app/user_app/features/subscription/bloc/gift_subscription_cubit/gift_subscription_cubit.dart';
import 'package:muta_app/user_app/features/subscription/data/datasource/subscription_datasource.dart';
import 'package:muta_app/user_app/features/subscription/data/models/gift_overview_model.dart';
import 'package:muta_app/user_app/features/subscription/presentation/screens/gift_subscription_screen.dart';

class _MockDatasource extends Mock implements SubscriptionDatasource {}

const _recipient = PreviousRecipient(
  name: 'Alex',
  email: 'alex@example.com',
  phoneNumber: '08012345678',
);

GiftOverviewModel _overview(int sent) => GiftOverviewModel(
  isFirstTimeGifter: false,
  stats: GiftStats(sent: sent),
  couponBalance: 0,
  previousRecipients: const [_recipient],
  sent: const [],
  received: const [],
  howItWorks: const [],
);

void main() {
  final overview = _overview(1);

  blocTest<GiftSubscriptionCubit, GiftSubscriptionState>(
    'allows selecting the same recipient again after the first prefill',
    build: () => GiftSubscriptionCubit(() async => overview),
    act: (cubit) async {
      await cubit.load();
      cubit.selectRecipient(_recipient);
      cubit.consumeRecipient();
      cubit.selectRecipient(_recipient);
    },
    expect: () => [
      GiftSubscriptionState(overview: overview),
      GiftSubscriptionState(overview: overview, recipient: _recipient),
      GiftSubscriptionState(overview: overview),
      GiftSubscriptionState(overview: overview, recipient: _recipient),
    ],
  );

  testWidgets('prefills gift details and refreshes after viewing history', (
    tester,
  ) async {
    final datasource = _MockDatasource();
    var calls = 0;
    when(
      () => datasource.getGiftOverview(),
    ).thenAnswer((_) async => _overview(++calls == 1 ? 1 : 4));
    sl.registerSingleton<SubscriptionDatasource>(datasource);
    addTearDown(() => sl.unregister<SubscriptionDatasource>());

    await tester.pumpWidget(
      const MaterialApp(
        home: GiftSubscriptionScreen(
          emailAddress: null,
          firstName: null,
          phoneNumber: null,
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Gift someone again'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Gift again'));
    await tester.pumpAndSettle();
    expect(find.text('Gift Alex again?'), findsOneWidget);
    await tester.tap(find.text('Edit details'));
    await tester.pumpAndSettle();

    final fields = tester.widgetList<EditableText>(find.byType(EditableText));
    expect(
      fields.map((field) => field.controller.text),
      containsAll(['Alex', 'alex@example.com', '08012345678']),
    );

    final history = find.text('View gift history');
    await tester.ensureVisible(history);
    await tester.tap(history);
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    verify(() => datasource.getGiftOverview()).called(2);
    expect(find.text('4'), findsOneWidget);
  });
}
