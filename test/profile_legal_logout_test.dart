import 'package:delivery/src/core/utils/navigation/app_routes.dart';
import 'package:delivery/src/presentation/view/profile/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

void main() {
  testWidgets('profile opens privacy and terms screens', (tester) async {
    await tester.pumpWidget(MaterialApp(home: ProfileScreen(onBack: () {})));

    await tester.tap(find.byKey(const Key('profilePrivacy')));
    await tester.pumpAndSettle();
    expect(find.text('Privacy Policy'), findsOneWidget);
    expect(find.text('Condition & Attending'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('profileTerms')));
    await tester.pumpAndSettle();
    expect(find.text('Terms and Condition'), findsOneWidget);
    expect(find.text('Terms & Uses'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('logout asks for confirmation and cancel closes dialog', (
    tester,
  ) async {
    await tester.pumpWidget(MaterialApp(home: ProfileScreen(onBack: () {})));

    await tester.tap(find.byKey(const Key('profileLogout')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('logoutConfirmationDialog')), findsOneWidget);
    expect(find.text('Are you Sure !!'), findsOneWidget);

    await tester.tap(find.byKey(const Key('cancelLogoutButton')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('logoutConfirmationDialog')), findsNothing);
  });

  testWidgets('confirming logout returns to login', (tester) async {
    Get.testMode = true;
    addTearDown(Get.reset);
    await tester.pumpWidget(
      GetMaterialApp(
        getPages: AppRoutes.pages,
        home: ProfileScreen(onBack: () {}),
      ),
    );

    await tester.tap(find.byKey(const Key('profileLogout')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('confirmLogoutButton')));
    await tester.pumpAndSettle();

    expect(find.text('QuickBite'), findsOneWidget);
    expect(find.text('Enter Phone Number'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
