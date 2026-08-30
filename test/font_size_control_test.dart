import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lapis/utils/font_sizes.dart';
import 'package:lapis/widgets/font_size_control.dart';

void main() {
  Widget wrap(double value, ValueChanged<double> onChanged) {
    return MaterialApp(
      home: Scaffold(
        body: FontSizeControl(value: value, onChanged: onChanged),
      ),
    );
  }

  testWidgets('renders as a compact Tt icon', (tester) async {
    await tester.pumpWidget(wrap(16, (_) {}));
    expect(find.text('Tt'), findsOneWidget);
    // No value is shown until the icon is actually held.
    expect(find.byKey(const Key('font-size-preview-bubble')), findsNothing);
  });

  testWidgets(
      'holding and dragging up shows a live preview bubble and steps through standard sizes upward',
      (tester) async {
    double? lastValue;
    await tester.pumpWidget(wrap(16, (v) => lastValue = v));

    final center = tester.getCenter(find.byKey(const Key('font-size-drag-area')));
    final gesture = await tester.startGesture(center);
    await tester.pump(kLongPressTimeout + kPressTimeout);

    expect(find.byKey(const Key('font-size-preview-bubble')), findsOneWidget);

    // 16 -> 18 -> 20 -> 24: three steps up, well within a 100px drag at
    // 24px/step (4 steps), landing on the next standard size above 16.
    await gesture.moveBy(const Offset(0, -100));
    await tester.pump();

    expect(lastValue, isNotNull);
    expect(standardFontSizes, contains(lastValue));
    expect(lastValue, greaterThan(16));
    expect(find.text('${lastValue!.round()}'), findsOneWidget);

    await gesture.up();
    await tester.pump();
    expect(find.byKey(const Key('font-size-preview-bubble')), findsNothing);
  });

  testWidgets('holding and dragging down steps through standard sizes downward',
      (tester) async {
    double? lastValue;
    await tester.pumpWidget(wrap(24, (v) => lastValue = v));

    final center = tester.getCenter(find.byKey(const Key('font-size-drag-area')));
    final gesture = await tester.startGesture(center);
    await tester.pump(kLongPressTimeout + kPressTimeout);
    await gesture.moveBy(const Offset(0, 100));
    await tester.pump();
    await gesture.up();

    expect(lastValue, isNotNull);
    expect(lastValue, lessThan(24));
  });

  testWidgets('double-tapping opens a dialog to type a custom size', (tester) async {
    double? lastValue;
    await tester.pumpWidget(wrap(16, (v) => lastValue = v));

    final dragArea = find.byKey(const Key('font-size-drag-area'));
    await tester.tap(dragArea);
    await tester.pump(const Duration(milliseconds: 50));
    await tester.tap(dragArea);
    await tester.pumpAndSettle();

    expect(find.text('Custom font size'), findsOneWidget);

    await tester.enterText(find.byKey(const Key('font-size-custom-field')), '72');
    await tester.tap(find.byKey(const Key('font-size-custom-save')));
    await tester.pumpAndSettle();

    expect(lastValue, 72.0);
  });

  testWidgets('a custom size above the max is clamped', (tester) async {
    double? lastValue;
    await tester.pumpWidget(wrap(16, (v) => lastValue = v));

    final dragArea = find.byKey(const Key('font-size-drag-area'));
    await tester.tap(dragArea);
    await tester.pump(const Duration(milliseconds: 50));
    await tester.tap(dragArea);
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('font-size-custom-field')), '500');
    await tester.tap(find.byKey(const Key('font-size-custom-save')));
    await tester.pumpAndSettle();

    expect(lastValue, maxCustomFontSize);
  });
}
