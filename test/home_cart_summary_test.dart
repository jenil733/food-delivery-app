import 'package:delivery/src/core/constant/app_image.dart';
import 'package:delivery/src/presentation/controller/cart_controller.dart';
import 'package:delivery/src/presentation/view/cart/home_cart_summary.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('home cart summary provides menu checkout and clear actions', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(303, 646);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final cart = CartController()
      ..addItem(
        name: 'Chicken Biriyani',
        image: popularChickenBiryani,
        price: 120,
      );
    var viewedMenu = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          bottomNavigationBar: HomeCartSummary(
            controller: cart,
            onViewMenu: () => viewedMenu = true,
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('Chicken Biriyani'), findsOneWidget);
    expect(find.text('Quick Bite Restaurant'), findsOneWidget);
    expect(find.text('1 item | ₹120'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.byKey(const Key('homeViewFullMenuButton')));
    expect(viewedMenu, isTrue);

    await tester.tap(find.byKey(const Key('homeCartCheckoutButton')));
    await tester.pumpAndSettle();
    expect(find.text('Checkout'), findsOneWidget);

    Navigator.of(tester.element(find.text('Checkout').first)).pop();
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('clearHomeCartButton')));
    expect(cart.items, isEmpty);
  });
}
