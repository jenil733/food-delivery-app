import 'package:delivery/src/presentation/view/checkout/checkout_screen.dart';
import 'package:delivery/src/presentation/view/checkout/order_summary_screen.dart';
import 'package:delivery/src/presentation/view/checkout/order_success_screen.dart';
import 'package:delivery/src/presentation/view/checkout/payment_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('tracking timeline opens before the live delivery map', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(303, 646);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: OrderSuccessScreen()));

    await tester.tap(find.byKey(const Key('trackOrderButton')));
    await tester.pumpAndSettle();

    expect(find.text('Order Tracking'), findsOneWidget);
    expect(find.text('Order ID #1025'), findsOneWidget);
    expect(find.text('Order confirmed'), findsOneWidget);
    expect(find.text('Delivered'), findsOneWidget);
    expect(find.byKey(const Key('liveDeliveryMap')), findsNothing);

    await tester.tap(find.byKey(const Key('timelineTrackMapButton')));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('Live Tracking'), findsOneWidget);
    expect(find.byKey(const Key('liveDeliveryMap')), findsOneWidget);
    expect(find.text('TRACKING #3642'), findsOneWidget);
    expect(find.text('YOUR LOCATION'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('place order opens the success screen', (tester) async {
    tester.view.physicalSize = const Size(303, 646);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: PaymentScreen()));

    await tester.tap(find.byKey(const Key('placeOrderButton')));
    await tester.pumpAndSettle();

    expect(find.text('Your Order Placed\nSuccessfully'), findsOneWidget);
    expect(find.byKey(const Key('deliveryRiderImage')), findsOneWidget);
    expect(find.byKey(const Key('trackOrderButton')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('pay now opens payment and allows method selection', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(303, 646);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: OrderSummaryScreen()));

    await tester.tap(find.byKey(const Key('payNowButton')));
    await tester.pumpAndSettle();

    expect(find.text('Payment Method'), findsOneWidget);
    expect(find.text('Online Transaction'), findsOneWidget);
    expect(find.text('Cash on delivery'), findsOneWidget);
    expect(find.byKey(const Key('placeOrderButton')), findsOneWidget);
    BoxDecoration indicatorDecoration(String method) =>
        tester
                .widget<DecoratedBox>(
                  find.byKey(Key('paymentIndicator_$method')),
                )
                .decoration
            as BoxDecoration;
    expect(
      indicatorDecoration('Cash on delivery').color,
      const Color(0xFFFC9603),
    );
    expect(indicatorDecoration('Online Transaction').color, Colors.transparent);

    await tester.tap(find.byKey(const Key('onlinePaymentOption')));
    await tester.pumpAndSettle();

    expect(
      indicatorDecoration('Online Transaction').color,
      const Color(0xFFFC9603),
    );
    expect(indicatorDecoration('Cash on delivery').color, Colors.transparent);
    expect(tester.takeException(), isNull);
  });

  testWidgets('continue opens the order summary screen', (tester) async {
    tester.view.physicalSize = const Size(303, 646);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: CheckoutScreen()));

    await tester.tap(find.byKey(const Key('checkoutContinueButton')));
    await tester.pumpAndSettle();

    expect(find.text('Order summary'), findsWidgets);
    expect(find.byKey(const Key('orderItemCard')), findsOneWidget);
    expect(find.text('Chicken Biriyani'), findsNWidgets(2));
    expect(find.text('10%'), findsOneWidget);
    expect(find.text('₹108'), findsOneWidget);
    expect(find.byKey(const Key('payNowButton')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('changes the current address and shows it on checkout', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: CheckoutScreen()));

    await tester.tap(find.byKey(const Key('changeAddressButton')));
    await tester.pumpAndSettle();

    expect(find.text('Change Address'), findsOneWidget);
    final addressField = find.byKey(const Key('addressField_Address'));
    expect(
      tester.widget<TextFormField>(addressField).controller?.text,
      '123, Bharathi street',
    );

    await tester.enterText(addressField, '45, Lake View Road');
    await tester.ensureVisible(find.byKey(const Key('saveAddressButton')));
    await tester.tap(find.byKey(const Key('saveAddressButton')));
    await tester.pumpAndSettle();

    expect(find.textContaining('45, Lake View Road'), findsOneWidget);
    expect(find.textContaining('Chennai, Tamil Nadu - 624001'), findsOneWidget);
  });

  testWidgets('adds a new address and shows it on checkout', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: CheckoutScreen()));

    await tester.tap(find.text('Add new Address'));
    await tester.pumpAndSettle();

    expect(find.text('Add Address'), findsOneWidget);
    await tester.enterText(
      find.byKey(const Key('addressField_Full Name')),
      'Anita Kumar',
    );
    await tester.enterText(
      find.byKey(const Key('addressField_Phone number')),
      '9123456789',
    );
    await tester.enterText(
      find.byKey(const Key('addressField_Pincode')),
      '600028',
    );
    await tester.enterText(
      find.byKey(const Key('addressField_Address')),
      '8, Beach Road',
    );
    await tester.enterText(
      find.byKey(const Key('addressField_Landmarks (Optional)')),
      'Near City Park',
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

    expect(find.text('Anita Kumar'), findsOneWidget);
    expect(
      find.textContaining('8, Beach Road, Near City Park'),
      findsOneWidget,
    );
    expect(find.text('9123456789'), findsOneWidget);
  });
}
