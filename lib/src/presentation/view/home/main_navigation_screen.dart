import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/widgets/app_bottom_bar.dart';
import 'package:delivery/src/presentation/controller/cart_controller.dart';
import 'package:delivery/src/presentation/controller/home_controller.dart';
import 'package:delivery/src/presentation/view/cart/cart_screen.dart';
import 'package:delivery/src/presentation/view/cart/home_cart_summary.dart';
import 'package:delivery/src/presentation/view/home/home_screen.dart';
import 'package:delivery/src/presentation/view/profile/profile_screen.dart';
import 'package:delivery/src/presentation/view/restaurant/restaurant_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MainNavigationScreen extends GetView<HomeController> {
  const MainNavigationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        backgroundColor: AppColors.background,
        body: IndexedStack(
          index: controller.selectedNavigationIndex.value,
          children: [
            const HomeScreen(),
            CartScreen(
              onContinueOrdering: () => controller.selectNavigationItem(0),
            ),
            RestaurantListScreen(
              title: 'Restaurant',
              restaurants: [
                ...controller.nearbyRestaurants,
                ...controller.popularRestaurants,
              ],
              onBack: () => controller.selectNavigationItem(0),
            ),
            ProfileScreen(onBack: () => controller.selectNavigationItem(0)),
          ],
        ),
        bottomNavigationBar: _MainBottomArea(
          currentIndex: controller.selectedNavigationIndex.value,
          onTap: controller.selectNavigationItem,
        ),
      ),
    );
  }
}

class _MainBottomArea extends StatelessWidget {
  const _MainBottomArea({required this.currentIndex, required this.onTap});

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final cart = Get.find<CartController>();
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Obx(
          () => currentIndex == 0 && cart.items.isNotEmpty
              ? HomeCartSummary(controller: cart, onViewMenu: () => onTap(2))
              : const SizedBox.shrink(),
        ),
        AppBottomBar(currentIndex: currentIndex, onTap: onTap),
      ],
    );
  }
}
