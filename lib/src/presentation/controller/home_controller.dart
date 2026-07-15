import 'package:delivery/src/core/constant/app_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  HomeController({int initialNavigationIndex = 0})
    : selectedNavigationIndex = initialNavigationIndex.obs;

  final TextEditingController searchController = TextEditingController();
  final RxInt selectedNavigationIndex;
  final RxString searchQuery = ''.obs;

  final List<HomeCategory> categories = const [
    HomeCategory(label: 'Tasty Bites', image: categoryTasty),
    HomeCategory(label: 'Food Hub', image: categoryFood),
    HomeCategory(label: 'Healthy', image: categoryHealthy),
    HomeCategory(label: 'Restaurant', image: categoryRestaurant),
  ];

  final List<HomeRestaurant> nearbyRestaurants = const [
    HomeRestaurant(name: 'Hot Bowl', image: restaurantPizza),
    HomeRestaurant(name: 'Hut Hub', image: restaurantCurry),
    HomeRestaurant(name: 'Pizza Palace', image: restaurantPizza),
    HomeRestaurant(name: 'Burger Bann', image: restaurantBurger),
  ];

  final List<HomeRestaurant> popularRestaurants = const [
    HomeRestaurant(name: 'Hut Hub', image: restaurantCurry),
    HomeRestaurant(name: 'Pizza Palace', image: restaurantPizza),
    HomeRestaurant(name: 'Burger Bann', image: restaurantBurger),
  ];

  void onSearchChanged(String value) => searchQuery.value = value.trim();

  void selectNavigationItem(int index) {
    selectedNavigationIndex.value = index;
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}

class HomeCategory {
  const HomeCategory({required this.label, required this.image});

  final String label;
  final String image;
}

class HomeRestaurant {
  const HomeRestaurant({
    required this.name,
    required this.image,
    this.distance = '0.4 KM',
    this.rating = 4.5,
  });

  final String name;
  final String image;
  final String distance;
  final double rating;
}
