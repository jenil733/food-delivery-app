import 'package:delivery/src/core/constant/app_image.dart';
import 'package:delivery/src/presentation/controller/cart_controller.dart';
import 'package:delivery/src/presentation/controller/restaurant_details_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoryMenuController extends GetxController {
  late final FoodCategoryItem category;

  late final List<CategoryDish> dishes;

  @override
  void onInit() {
    super.onInit();
    category = Get.arguments is FoodCategoryItem
        ? Get.arguments as FoodCategoryItem
        : const FoodCategoryItem('Biriyani', foodBiryani, Color(0xFFFFF7F4));

    final categoryName = category.name.replaceAll('\n', ' ');
    dishes = [
      CategoryDish('Chicken $categoryName', popularChickenBiryani, 120),
      CategoryDish('Mutton $categoryName', foodBiryani, 180),
      CategoryDish('Paneer $categoryName', restaurantCurry, 160),
      CategoryDish('Egg $categoryName', restaurantBowl, 170),
      CategoryDish('Fish $categoryName', restaurantPizza, 180),
    ];
  }

  CartController get _cart => Get.isRegistered<CartController>()
      ? Get.find<CartController>()
      : Get.put<CartController>(CartController(), permanent: true);

  int get addedItemCount => _cart.itemCount;

  int quantityFor(int index) => _cart.quantityFor(dishes[index].name);

  void addItem(int index) {
    final dish = dishes[index];
    _cart.addItem(name: dish.name, image: dish.image, price: dish.price);
  }

  void removeItem(int index) {
    if (quantityFor(index) == 0) return;
    _cart.decreaseItemByName(dishes[index].name);
  }
}

class CategoryDish {
  const CategoryDish(this.name, this.image, this.price);

  final String name;
  final String image;
  final int price;
}
