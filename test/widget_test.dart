// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:delivery/main.dart';
import 'package:delivery/src/core/constant/app_image.dart';
import 'package:delivery/src/core/widgets/app_bottom_bar.dart';
import 'package:delivery/src/presentation/view/location/location_set_screen.dart';
import 'package:delivery/src/presentation/view/splash/splash_screen.dart';

void main() {
  testWidgets('Splash screen renders', (WidgetTester tester) async {
    await tester.runAsync(
      () => preloadEmbeddedSvgAssets(const [
        appLogo,
        splashTopPizza,
        splashBurger,
        splashSandwich,
        splashBottomPizza,
      ]),
    );
    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('Delicious Food Delivered Fast'), findsOneWidget);
    expect(find.byType(EmbeddedSvgAsset), findsNWidgets(5));
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
    expect(find.text('Delicious food Anytime'), findsOneWidget);
  });

  testWidgets('Location screen fits a small device and renders its images', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(303, 646);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.runAsync(
      () => preloadEmbeddedSvgAssets(const [locationScreen, locationMap]),
    );
    await tester.pumpWidget(const MaterialApp(home: LocationSetScreen()));
    await tester.pumpAndSettle();

    expect(find.byType(EmbeddedSvgAsset), findsNWidgets(2));
    expect(tester.takeException(), isNull);

    tester.view.viewInsets = const FakeViewPadding(bottom: 250);
    addTearDown(tester.view.resetViewInsets);
    await tester.pump();

    expect(tester.takeException(), isNull);
  });

  testWidgets('Bottom bar shows only the selected item label', (
    WidgetTester tester,
  ) async {
    var selectedIndex = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: StatefulBuilder(
          builder: (context, setState) => Scaffold(
            bottomNavigationBar: AppBottomBar(
              currentIndex: selectedIndex,
              onTap: (index) => setState(() => selectedIndex = index),
            ),
          ),
        ),
      ),
    );

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Cart'), findsNothing);

    await tester.tap(find.bySemanticsLabel('Cart'));
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsNothing);
    expect(find.text('Cart'), findsOneWidget);
  });
}
