import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:today_wedding/app.dart';

void main() {
  testWidgets('App renders without errors', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: TodayWeddingApp(),
      ),
    );
    expect(find.text('Today Wedding'), findsWidgets);
  });
}
