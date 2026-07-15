import 'package:delivery/src/presentation/view/profile/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('profile addresses opens list and adds a saved address', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(MaterialApp(home: ProfileScreen(onBack: () {})));

    await tester.tap(find.byKey(const Key('profileAddresses')));
    await tester.pumpAndSettle();

    expect(find.text('Saved Addresses'), findsOneWidget);
    expect(find.byKey(const Key('savedAddressCard_0')), findsOneWidget);
    expect(find.textContaining('123, Bharathi street'), findsOneWidget);

    await tester.tap(find.byKey(const Key('addProfileAddressButton')));
    await tester.pumpAndSettle();

    expect(find.text('Add Address'), findsWidgets);
    await tester.enterText(
      find.byKey(const Key('addressField_Full Name')),
      'Priya Kumar',
    );
    await tester.enterText(
      find.byKey(const Key('addressField_Phone number')),
      '9123456789',
    );
    await tester.enterText(
      find.byKey(const Key('addressField_Pincode')),
      '600040',
    );
    await tester.enterText(
      find.byKey(const Key('addressField_Address')),
      '25, Park Avenue',
    );
    await tester.enterText(
      find.byKey(const Key('addressField_City')),
      'Chennai',
    );
    await tester.enterText(
      find.byKey(const Key('addressField_State')),
      'Tamil Nadu',
    );

    await tester.ensureVisible(find.byKey(const Key('saveAddressButton')));
    await tester.tap(find.byKey(const Key('saveAddressButton')));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('savedAddressCard_1')), findsOneWidget);
    expect(find.text('Priya Kumar'), findsOneWidget);
    expect(find.textContaining('25, Park Avenue'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
