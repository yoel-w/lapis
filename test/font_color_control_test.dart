import 'package:drift/native.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lapis/data/database.dart';
import 'package:lapis/utils/color_hex.dart';
import 'package:lapis/widgets/font_color_control.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() => db.close());

  Widget wrap(Color? value, ValueChanged<Color?> onChanged) {
    return MaterialApp(
      home: Scaffold(
        body: FontColorControl(database: db, value: value, onChanged: onChanged),
      ),
    );
  }

  Future<void> holdSwatch(WidgetTester tester, Finder swatch) async {
    final gesture = await tester.startGesture(tester.getCenter(swatch));
    await tester.pump(kLongPressTimeout + kPressTimeout);
    await gesture.up();
  }

  testWidgets('tapping a quick swatch applies that color', (tester) async {
    Color? lastValue = Colors.pink; // sentinel to prove it changed
    await tester.pumpWidget(wrap(null, (v) => lastValue = v));
    await tester.pump();

    await tester.tap(find.byKey(const Key('font-color-button')));
    await tester.pumpAndSettle();

    final target = defaultQuickFontColors[1];
    await tester.tap(find.byKey(Key('font-color-swatch-${colorToHex(target)}')));
    await tester.pumpAndSettle();

    expect(lastValue, target);
  });

  testWidgets('tapping Default resets to null', (tester) async {
    Color? lastValue = Colors.pink; // sentinel
    await tester.pumpWidget(wrap(defaultQuickFontColors.first, (v) => lastValue = v));
    await tester.pump();

    await tester.tap(find.byKey(const Key('font-color-button')));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('font-color-reset')));
    await tester.pumpAndSettle();

    expect(lastValue, isNull);
  });

  testWidgets('tapping Cancel does not call onChanged', (tester) async {
    var called = false;
    await tester.pumpWidget(wrap(null, (_) => called = true));
    await tester.pump();

    await tester.tap(find.byKey(const Key('font-color-button')));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();

    expect(called, isFalse);
  });

  testWidgets('applying a custom picked color calls onChanged with it', (tester) async {
    Color? lastValue;
    await tester.pumpWidget(wrap(null, (v) => lastValue = v));
    await tester.pump();

    await tester.tap(find.byKey(const Key('font-color-button')));
    await tester.pumpAndSettle();

    // Without touching the picker, "Apply" should report the dialog's
    // initial color (black, since no value was set going in).
    await tester.tap(find.byKey(const Key('font-color-custom-save')));
    await tester.pumpAndSettle();

    expect(lastValue, Colors.black);
  });

  testWidgets('holding a swatch enters edit mode instead of applying it', (tester) async {
    var called = false;
    await tester.pumpWidget(wrap(null, (_) => called = true));
    await tester.pump();

    await tester.tap(find.byKey(const Key('font-color-button')));
    await tester.pumpAndSettle();

    final swatch = find.byKey(
      Key('font-color-swatch-${colorToHex(defaultQuickFontColors[2])}'),
    );
    await holdSwatch(tester, swatch);
    await tester.pumpAndSettle();

    expect(called, isFalse);
    expect(find.byKey(const Key('font-color-apply-change')), findsOneWidget);
    expect(find.byKey(const Key('font-color-custom-save')), findsNothing);
  });

  testWidgets('canceling a slot edit leaves the saved palette untouched', (tester) async {
    await tester.pumpWidget(wrap(null, (_) {}));
    await tester.pump();

    await tester.tap(find.byKey(const Key('font-color-button')));
    await tester.pumpAndSettle();

    final swatch = find.byKey(
      Key('font-color-swatch-${colorToHex(defaultQuickFontColors[0])}'),
    );
    await holdSwatch(tester, swatch);
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('font-color-cancel-edit')));
    await tester.pumpAndSettle();

    // Back to the normal action row.
    expect(find.byKey(const Key('font-color-custom-save')), findsOneWidget);

    final saved = await db.select(db.quickFontColors).get();
    expect(
      saved.map((e) => e.colorHex).toList(),
      defaultQuickFontColorHexes,
    );
  });

  testWidgets(
      'applying a slot change persists it and the new color is used on next open',
      (tester) async {
    await tester.pumpWidget(wrap(null, (_) {}));
    await tester.pump();

    await tester.tap(find.byKey(const Key('font-color-button')));
    await tester.pumpAndSettle();

    final originalHex = colorToHex(defaultQuickFontColors[3]);
    await holdSwatch(tester, find.byKey(Key('font-color-swatch-$originalHex')));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).last, 'FF00FF');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('font-color-apply-change')));
    await tester.pumpAndSettle();

    final saved = await db.select(db.quickFontColors).get();
    expect(saved[3].colorHex, '#ff00ff');

    // Close and reopen: the swatch at that slot should now be magenta.
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('font-color-button')));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('font-color-swatch-#ff00ff')), findsOneWidget);
  });
}
