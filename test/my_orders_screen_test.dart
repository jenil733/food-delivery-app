import 'package:delivery/src/presentation/view/orders/my_orders_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  void setPhoneSize(WidgetTester tester) {
    tester.view.physicalSize = const Size(303, 646);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  testWidgets('view opens order details and reorder opens checkout', (
    tester,
  ) async {
    setPhoneSize(tester);
    await tester.pumpWidget(const MaterialApp(home: MyOrdersScreen()));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('viewOrderButton_0')));
    await tester.pumpAndSettle();

    expect(find.text('View Orders'), findsOneWidget);
    expect(find.text('Chilly Noodles'), findsOneWidget);
    expect(find.text('₹180'), findsNWidgets(2));

    await tester.tap(find.byKey(const Key('reorderButton')));
    await tester.pumpAndSettle();

    expect(find.text('Checkout'), findsOneWidget);
    expect(find.text('Delivery Address'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('track order opens the live map', (tester) async {
    setPhoneSize(tester);
    await tester.pumpWidget(const MaterialApp(home: MyOrdersScreen()));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('trackOrderButton_0')));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('Live Tracking'), findsOneWidget);
    expect(find.byKey(const Key('liveDeliveryMap')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
