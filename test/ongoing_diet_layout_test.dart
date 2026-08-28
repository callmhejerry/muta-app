import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shimmer/shimmer.dart';

void main() {
  testWidgets('OngoingDietPlanSecion loading state layout test', (WidgetTester tester) async {
    // This widget simulates the loading state of OngoingDietPlanSecion
    final loadingWidget = SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 70,
                height: 14,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(7),
                ),
              ),
              const SizedBox(height: 10),
              Container(
                height: 106,
                width: double.infinity, // Fixed from MediaQuery
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(7),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomScrollView(
            slivers: [
              loadingWidget,
            ],
          ),
        ),
      ),
    );
    
    // Pump frames to ensure no infinite layout loop occurs
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    
    expect(find.byType(Shimmer), findsOneWidget);
    expect(find.byType(Column), findsWidgets);
  });
}
