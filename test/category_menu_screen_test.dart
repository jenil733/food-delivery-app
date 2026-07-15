import 'package:delivery/src/core/constant/app_image.dart';
import 'package:delivery/src/presentation/controller/cart_controller.dart';
import 'package:delivery/src/presentation/controller/category_menu_controller.dart';
import 'package:delivery/src/presentation/view/restaurant/category_menu_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

void main() {
  tearDown(Get.reset);

  testWidgets('dish add button becomes quantity control and updates cart', (
    tester,
  ) async {
    final cart = Get.put(CartController());
    Get.put(CategoryMenuController());

    await tester.pumpWidget(const GetMaterialApp(home: CategoryMenuScreen()));
    await tester.pump();

    const dishName = 'Chicken Biriyani';
    expect(find.byKey(const Key('viewAddedItemsButton')), findsNothing);
    expect(find.byKey(const Key('addDish_$dishName')), findsOneWidget);

    await tester.tap(find.byKey(const Key('addDish_$dishName')));
    await tester.pump();

    expect(find.byKey(const Key('dishQuantity_$dishName')), findsOneWidget);
    expect(find.text('1 item added'), findsOneWidget);
    expect(cart.quantityFor(dishName), 1);

    await tester.tap(find.byKey(const Key('increaseDish_$dishName')));
    await tester.pump();

    expect(find.text('2 items added'), findsOneWidget);
    expect(cart.quantityFor(dishName), 2);

    await tester.tap(find.byKey(const Key('decreaseDish_$dishName')));
    await tester.pump();

    expect(find.text('1 item added'), findsOneWidget);
    expect(cart.quantityFor(dishName), 1);
    expect(tester.takeException(), isNull);
  });

  testWidgets('item added from detail is reflected when category is shown', (
    tester,
  ) async {
    final cart = Get.put(CartController());
    Get.put(CategoryMenuController());

    await tester.pumpWidget(const GetMaterialApp(home: CategoryMenuScreen()));
    await tester.pump();

    cart.addItem(
      name: 'Chicken Biriyani',
      image: popularChickenBiryani,
      price: 120,
    );
    await tester.pump();

    expect(find.text('1 item added'), findsOneWidget);
    expect(
      find.byKey(const Key('dishQuantity_Chicken Biriyani')),
      findsOneWidget,
    );
    expect(find.byKey(const Key('viewAddedItemsButton')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
