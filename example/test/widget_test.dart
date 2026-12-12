import 'package:example/demos.dart';
import 'package:example/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mockup/mockup.dart';

void main() {
  setUp(() {
    // A tall screen, so every home card fits without scrolling.
    final view =
        TestWidgetsFlutterBinding.instance.platformDispatcher.views.single;
    view.physicalSize = const Size(1080, 4000);
    view.devicePixelRatio = 1.0;
  });
  tearDown(
    () => TestWidgetsFlutterBinding.instance.platformDispatcher.views.single
        .reset(),
  );

  testWidgets('home screen shows a card for every demo', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('📦 Mockup'), findsWidgets);
    for (final demo in demos) {
      expect(find.text(demo.title), findsOneWidget);
      expect(find.text(demo.code), findsOneWidget);
    }
  });

  testWidgets('API simulation loads pages and recovers from errors', (
    tester,
  ) async {
    Mockup.seed(1);
    addTearDown(Mockup.seed);

    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('API simulation'));
    // Finish the route transition (300 ms) but not the 500 ms fetch delay.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    // Wait for the first page, retrying any simulated failure.
    for (var i = 0; i < 10 && find.text('#1').evaluate().isEmpty; i++) {
      await tester.pump(const Duration(seconds: 1));
      if (find.text('Retry').evaluate().isNotEmpty) {
        await tester.tap(find.text('Retry'));
        await tester.pump();
      }
    }

    expect(find.text('#1'), findsOneWidget);
    expect(find.byType(MockAvatar), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('new values replace the old ones', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Text'));
    await tester.pumpAndSettle();

    String firstValue() =>
        tester.widget<SelectableText>(find.byType(SelectableText).first).data!;
    final before = firstValue();
    await tester.tap(find.text('New values'));
    await tester.pump();
    expect(firstValue(), isNot(before));
  });

  for (final demo in demos) {
    testWidgets('"${demo.title}" screen opens without errors', (tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.tap(find.text(demo.title));
      // Let the route transition finish, without waiting on spinners.
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));

      expect(find.byType(BackButton), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
