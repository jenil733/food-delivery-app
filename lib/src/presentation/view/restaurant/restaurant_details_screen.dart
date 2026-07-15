import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:delivery/src/core/utils/navigation/app_routes.dart';
import 'package:delivery/src/core/widgets/common_app_bar.dart';
import 'package:delivery/src/core/widgets/rating_stars.dart';
import 'package:delivery/src/presentation/controller/cart_controller.dart';
import 'package:delivery/src/presentation/controller/home_controller.dart';
import 'package:delivery/src/presentation/controller/restaurant_details_controller.dart';
import 'package:delivery/src/presentation/controller/food_detail_controller.dart';
import 'package:delivery/src/presentation/view/cart/cart_added_bar.dart';
import 'package:delivery/src/presentation/view/restaurant/widgets/food_category_card.dart';
import 'package:delivery/src/presentation/view/restaurant/widgets/popular_dish_card.dart';
import 'package:delivery/src/presentation/view/splash/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RestaurantDetailsScreen extends GetView<RestaurantDetailsController> {
  const RestaurantDetailsScreen({super.key});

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
    final cart = Get.isRegistered<CartController>()
        ? Get.find<CartController>()
        : Get.put<CartController>(CartController(), permanent: true);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CommonAppBar(title: 'Restaurant Categories'),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _RestaurantSummary(controller: controller),
              const SizedBox(height: 18),
              Text('Categories', style: TextHelper.heading6),
              const SizedBox(height: 10),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: controller.categories.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.82,
                ),
                itemBuilder: (context, index) {
                  final category = controller.categories[index];
                  return FoodCategoryCard(
                    item: category,
                    onTap: () => Get.toNamed<void>(
                      AppRoutes.categoryMenu,
                      arguments: category,
                    ),
                  );
                },
              ),
              const SizedBox(height: 20),
              Text('Popular Picks', style: TextHelper.heading6),
              const SizedBox(height: 10),
              ...controller.popularDishes.map(
                (dish) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: PopularDishCard(
                    dish: dish,
                    onTap: () => Get.toNamed<void>(
                      AppRoutes.foodDetail,
                      arguments: FoodDetailArguments(
                        name: dish.name,
                        image: dish.image,
                        price: dish.price,
                        rating: dish.rating,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Obx(
        () => CartAddedBar(itemCount: cart.itemCount, onViewDetail: _openCart),
      ),
    );
  }
}

class _RestaurantSummary extends StatelessWidget {
  const _RestaurantSummary({required this.controller});

  final RestaurantDetailsController controller;

  @override
  Widget build(BuildContext context) {
    final restaurant = controller.restaurant;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(9),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF8C746E).withValues(alpha: 0.14),
            blurRadius: 6,
            spreadRadius: 0.5,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(9),
        clipBehavior: Clip.antiAlias,
        child: SizedBox(
          height: 100,
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(9),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: EmbeddedSvgAsset(
                    restaurant.image,
                    width: 82,
                    height: 82,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(4, 13, 11, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(restaurant.name, style: TextHelper.heading1),
                      const SizedBox(height: 7),
                      Text(
                        'South Indian, Chinese foods',
                        style: TextHelper.textbutton.copyWith(
                          fontSize: 10,
                          color: AppColors.textsecondary,
                        ),
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          Text(
                            '${restaurant.distance} • 5-10 mins',
                            style: TextHelper.textbutton.copyWith(fontSize: 10),
                          ),
                          const Spacer(),
                          RatingStars(rating: restaurant.rating, size: 12),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
