import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:muta_app/core/utils/int_extention.dart';
import 'package:muta_app/user_app/features/home/presentation/widgets/coupon_balance_widget.dart';

void main() {
  testWidgets('hides the amount and reveals the latest balance after refresh', (
    tester,
  ) async {
    const startingBalance = 1250;
    const refreshedBalance = 2500;
    final balance = ValueNotifier<num>(startingBalance);
    addTearDown(balance.dispose);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ValueListenableBuilder<num>(
            valueListenable: balance,
            builder: (_, value, _) => CouponBalanceWidget(
              balance: value,
              onRefresh: () => balance.value = refreshedBalance,
            ),
          ),
        ),
      ),
    );

    expect(find.text(startingBalance.formatToNaira()), findsOneWidget);
    await tester.tap(find.byTooltip('Hide coupon balance'));
    await tester.pump();
    expect(find.text(startingBalance.formatToNaira()), findsNothing);
    expect(find.text('••••'), findsOneWidget);
    expect(find.byIcon(Icons.visibility_off_outlined), findsOneWidget);

    await tester.tap(find.text('Refresh'));
    await tester.pump();
    expect(find.text(refreshedBalance.formatToNaira()), findsNothing);
    expect(find.text('••••'), findsOneWidget);

    await tester.tap(find.byTooltip('Show coupon balance'));
    await tester.pump();
    expect(find.text(refreshedBalance.formatToNaira()), findsOneWidget);
    expect(find.text('••••'), findsNothing);
    expect(find.byIcon(Icons.visibility_outlined), findsOneWidget);
  });
}
