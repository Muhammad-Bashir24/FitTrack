import 'package:flutter_test/flutter_test.dart';
import 'package:fit_track/main.dart';

void main() {
  testWidgets('FitTrack tabs and workout flow navigation smoke test', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const FitTrackApp());

    // Home tab renders
    expect(find.text('Good morning, Bashir 👋'), findsOneWidget);

    // Navigate to Discover tab
    await tester.tap(find.text('Discover'));
    await tester.pumpAndSettle();
    expect(find.text('Discover Workouts'), findsOneWidget);

    // Navigate to Progress tab
    await tester.tap(find.text('Progress'));
    await tester.pumpAndSettle();
    expect(find.text('Progress & Analytics'), findsOneWidget);

    // Navigate to Profile tab
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Bashir'), findsOneWidget);
    expect(find.text('Strength & Hypertrophy Focus'), findsOneWidget);

    // Back to Home, scroll to Start Now, and launch Active Session
    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Start Now'), 300);
    await tester.tap(find.text('Start Now'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));
    expect(find.text('REST PERIOD'), findsOneWidget);
  });
}
