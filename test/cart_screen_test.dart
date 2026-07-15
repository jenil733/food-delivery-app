import 'package:delivery/src/core/constant/app_image.dart';
import 'package:delivery/src/core/utils/navigation/app_routes.dart';
import 'package:delivery/src/presentation/controller/cart_controller.dart';
import 'package:delivery/src/presentation/controller/home_controller.dart';
import 'package:delivery/src/presentation/view/cart/cart_screen.dart';
import 'package:delivery/src/presentation/view/home/main_navigation_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

void main() {
  testWidgets('filled cart updates quantity total and opens checkout', (
    tester,
  ) async {
    Get.testMode = true;
    final cart = Get.put(CartController());
    addTearDown(Get.reset);
    cart.addItem(
      name: 'Chicken Biriyani',
      image: popularChickenBiryani,
      price: 120,
    );
    cart.addItem(
      name: 'Chicken Biriyani',
      image: popularChickenBiryani,
      price: 120,
    );
    cart.addItem(name: 'Veg Noodles', image: popularNoodles, price: 100);

    await tester.pumpWidget(
      GetMaterialApp(home: CartScreen(onContinueOrdering: () {})),
    );
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('filledCartList')), findsOneWidget);
    expect(find.text('Chicken Biriyani'), findsOneWidget);
    expect(find.text('2'), findsOneWidget);
    expect(find.text('₹340'), findsOneWidget);

    await tester.tap(
      find.byKey(const Key('increaseCartItem_Chicken Biriyani')),
    );
    await tester.pump();
    expect(find.text('3'), findsOneWidget);
    expect(find.text('₹460'), findsOneWidget);

    await tester.tap(find.byKey(const Key('removeCartItem_Veg Noodles')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('removeCartItemDialog')), findsOneWidget);

    await tester.tap(find.byKey(const Key('cancelRemoveCartItemButton')));
    await tester.pumpAndSettle();
    expect(find.text('Veg Noodles'), findsOneWidget);

    await tester.tap(find.byKey(const Key('removeCartItem_Veg Noodles')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('confirmRemoveCartItemButton')));
    await tester.pumpAndSettle();
    expect(find.text('Veg Noodles'), findsNothing);
    expect(find.text('₹360'), findsOneWidget);

    await tester.tap(find.byKey(const Key('cartCheckoutButton')));
    await tester.pumpAndSettle();
    expect(find.text('Checkout'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('add to cart stays on food page and shows snackbar', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    Get.testMode = true;
    addTearDown(Get.reset);

    await tester.pumpWidget(
      GetMaterialApp(
        initialRoute: AppRoutes.foodDetail,
        getPages: AppRoutes.pages,
        initialBinding: BindingsBuilder(
          () => Get.put<CartController>(CartController(), permanent: true),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byKey(const Key('addToCartButton')));
    await tester.tap(find.byKey(const Key('addToCartButton')));
    await tester.pumpAndSettle();

    expect(find.text('Added to cart'), findsOneWidget);
    expect(find.text('Chicken Biriyani added to cart'), findsOneWidget);
    expect(find.text('1 item added'), findsNothing);
    expect(find.byKey(const Key('viewAddedItemsButton')), findsNothing);
    expect(find.byKey(const Key('addToCartButton')), findsOneWidget);
    final cart = Get.find<CartController>();
    expect(cart.items.length, 1);
    expect(cart.items.single.name, 'Chicken Biriyani');
    expect(tester.takeException(), isNull);
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
  });

  testWidgets('empty cart displays and back returns home', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    Get.testMode = true;
    Get.put(HomeController());
    addTearDown(Get.reset);

    await tester.pumpWidget(const GetMaterialApp(home: MainNavigationScreen()));
    await tester.pumpAndSettle();

    await tester.tap(find.bySemanticsLabel('Cart'));
    await tester.pumpAndSettle();

    expect(find.text('Your Cart Is Empty !'), findsOneWidget);
    expect(find.byKey(const Key('emptyCartIllustration')), findsOneWidget);
    expect(find.byKey(const Key('continueOrderingButton')), findsNothing);
    expect(tester.takeException(), isNull);

    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();

    expect(find.text('Chennai, Tamil Nadu'), findsOneWidget);
    expect(find.text('Search for restaurants, food...'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
  });
}
