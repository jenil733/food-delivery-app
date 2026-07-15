import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/utils/navigation/app_routes.dart';
import 'package:delivery/src/core/widgets/common_app_bar.dart';
import 'package:delivery/src/presentation/controller/category_menu_controller.dart';
import 'package:delivery/src/presentation/controller/food_detail_controller.dart';
import 'package:delivery/src/presentation/controller/home_controller.dart';
import 'package:delivery/src/presentation/view/cart/cart_added_bar.dart';
import 'package:delivery/src/presentation/view/restaurant/widgets/category_dish_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoryMenuScreen extends GetView<CategoryMenuController> {
  const CategoryMenuScreen({super.key});

  void _openCart() {
    if (Get.isRegistered<HomeController>()) {
      Get.find<HomeController>().selectNavigationItem(1);
      Get.until(
        (route) =>
            route.settings.name == AppRoutes.mainNavigation || route.isFirst,
      );
      return;
    }
    Get.offAllNamed<void>(AppRoutes.mainNavigation, arguments: 1);
  }

  @override
  Widget build(BuildContext context) {
    final title = controller.category.name.replaceAll('\n', ' ');

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CommonAppBar(title: title),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 110),
        itemCount: controller.dishes.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          return Obx(
            () => CategoryDishCard(
              dish: controller.dishes[index],
              quantity: controller.quantityFor(index),
              onIncrease: () => controller.addItem(index),
              onDecrease: () => controller.removeItem(index),
              onTap: () {
                final dish = controller.dishes[index];
                Get.toNamed<void>(
                  AppRoutes.foodDetail,
                  arguments: FoodDetailArguments(
                    name: dish.name,
                    image: dish.image,
                    price: dish.price,
                    rating: 4.5,
                  ),
                );
              },
            ),
          );
        },
      ),
      bottomNavigationBar: Obx(
        () => CartAddedBar(
          itemCount: controller.addedItemCount,
          onViewDetail: _openCart,
        ),
      ),
    );
  }
}
