import 'package:delivery/src/core/constant/app_image.dart';
import 'package:delivery/src/presentation/controller/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RestaurantDetailsController extends GetxController {
  late final HomeRestaurant restaurant;

  final List<FoodCategoryItem> categories = const [
    FoodCategoryItem('Biriyani', foodBiryani, Color(0xFFFFF7F4)),
    FoodCategoryItem('Burger', foodBurger, Color(0xFFF1FAFF)),
    FoodCategoryItem('Pizza', foodPizza, Color(0xFFFFFAE9)),
    FoodCategoryItem('Desserts', foodDessert, Color(0xFFFFF3F2)),
    FoodCategoryItem('Beverages', foodBeverage, Color(0xFFF0FFF9)),
    FoodCategoryItem('South Indian\nFoods', foodSouthIndian, Color(0xFFFFFAE9)),
    FoodCategoryItem('Ice cream', foodIceCream, Color(0xFFF1FAFF)),
    FoodCategoryItem('Biriyani', foodBiryani, Color(0xFFFFF1F8)),
  ];

  final List<PopularDish> popularDishes = const [
    PopularDish('Chicken Biriyani', popularChickenBiryani, 120, 4.5),
    PopularDish('Noodles', popularNoodles, 180, 4.5),
    PopularDish('Veg Pizza', foodPizza, 160, 3.5),
  ];

  @override
  void onInit() {
    super.onInit();
    restaurant = Get.arguments is HomeRestaurant
        ? Get.arguments as HomeRestaurant
        : const HomeRestaurant(name: 'Hot Bowl', image: restaurantBowl);
  }
}

class FoodCategoryItem {
  const FoodCategoryItem(this.name, this.image, this.backgroundColor);

  final String name;
  final String image;
  final Color backgroundColor;
}

class PopularDish {
  const PopularDish(this.name, this.image, this.price, this.rating);

  final String name;
  final String image;
  final int price;
  final double rating;
}
