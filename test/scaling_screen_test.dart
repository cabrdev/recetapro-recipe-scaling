import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:recetapro_scaling_demo/main.dart';

void main() {
  testWidgets('scale to eight and reset while preserving the unit price', (
    tester,
  ) async {
    await tester.pumpWidget(const RecipeScalingApp());
    expect(find.text(r'RD$139.71'), findsOneWidget);
    expect(find.text(r'RD$34.93'), findsOneWidget);
    await tester.tap(find.text('Scale to 8'));
    await tester.pumpAndSettle();
    expect(find.text(r'RD$279.42'), findsOneWidget);
    expect(find.text(r'RD$34.93'), findsOneWidget);
    await tester.tap(find.text('Reset to 4'));
    await tester.pumpAndSettle();
    expect(find.text(r'RD$139.71'), findsOneWidget);
  });

  testWidgets('stepper revises the total for a single added serving', (
    tester,
  ) async {
    await tester.pumpWidget(const RecipeScalingApp());
    await tester.tap(find.byTooltip('Increase servings'));
    await tester.pumpAndSettle();
    expect(find.text('5'), findsOneWidget);
    expect(find.text(r'RD$174.64'), findsOneWidget);
  });

  testWidgets('the demo fits a narrow viewport with large text', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(const RecipeScalingApp());
    expect(tester.takeException(), isNull);
  });
}
