import 'package:delivery/src/presentation/controller/home_controller.dart';
import 'package:delivery/src/presentation/view/home/main_navigation_screen.dart';
import 'package:delivery/src/presentation/view/profile/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

void main() {
  testWidgets('profile bottom navigation opens the profile screen', (
    tester,
  ) async {
    Get.testMode = true;
    Get.put(HomeController());
    addTearDown(Get.reset);

    await tester.pumpWidget(const GetMaterialApp(home: MainNavigationScreen()));
    await tester.pumpAndSettle();

    await tester.tap(find.bySemanticsLabel('Profile'));
    await tester.pumpAndSettle();

    expect(find.text('Lunara'), findsOneWidget);
    expect(find.text('My Orders'), findsOneWidget);

    await tester.tap(find.byKey(const Key('profileMyOrders')));
    await tester.pumpAndSettle();

    expect(find.text('My Orders'), findsOneWidget);
    expect(find.byKey(const Key('myOrdersList')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('profile screen fits a small phone and shows all menu items', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(303, 646);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(MaterialApp(home: ProfileScreen(onBack: () {})));
    await tester.pumpAndSettle();

    expect(find.text('Profile'), findsOneWidget);
    expect(find.text('Lunara'), findsOneWidget);
    expect(find.byKey(const Key('profileAvatar')), findsOneWidget);
    expect(find.text('My Orders'), findsOneWidget);
    expect(find.text('Addresses'), findsOneWidget);
    expect(find.text('Privacy & Policy'), findsOneWidget);
    expect(find.text('Terms & Condition'), findsOneWidget);
    expect(find.text('Log Out'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
