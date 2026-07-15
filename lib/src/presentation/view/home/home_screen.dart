import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/constant/app_image.dart';
import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:delivery/src/core/utils/navigation/app_routes.dart';
import 'package:delivery/src/presentation/controller/home_controller.dart';
import 'package:delivery/src/presentation/view/home/widgets/category_card.dart';
import 'package:delivery/src/presentation/view/home/widgets/restaurant_card.dart';
import 'package:delivery/src/presentation/view/restaurant/restaurant_list_screen.dart';
import 'package:delivery/src/presentation/view/splash/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.paddingOf(context).top;

    return CustomScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: [
        SliverToBoxAdapter(
          child: Container(
            height: topPadding + 112,
            padding: EdgeInsets.fromLTRB(20, topPadding + 10, 20, 12),
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(22)),
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  AppColors.secondary,
                  AppColors.primary,
                  AppColors.secondary2,
                ],
                stops: [0, .68, 1],
              ),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.location_on_rounded,
                      size: 17,
                      color: Colors.white,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      'Chennai, Tamil Nadu',
                      style: TextHelper.textbutton.copyWith(
                        fontSize: 11,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(
                      Icons.keyboard_arrow_down_rounded,
                      size: 17,
                      color: Colors.white,
                    ),
                    const Spacer(),
                    IconButton(
                      key: const Key('homeNotificationsButton'),
                      onPressed: () =>
                          Get.toNamed<void>(AppRoutes.orderNotifications),
                      padding: EdgeInsets.zero,
                      style: IconButton.styleFrom(
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      constraints: const BoxConstraints.tightFor(
                        width: 32,
                        height: 32,
                      ),
                      icon: const Icon(
                        Icons.notifications_none_rounded,
                        size: 25,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                _SearchField(controller: controller),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(24, 14, 24, 28),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: AspectRatio(
                  aspectRatio: 341 / 141,
                  child: const EmbeddedSvgAsset(homeBanner, fit: BoxFit.cover),
                ),
              ),
              const SizedBox(height: 16),
              Text('For you', style: TextHelper.heading6),
              const SizedBox(height: 10),
              Row(
                children: List.generate(controller.categories.length, (index) {
                  return Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(
                        right: index == controller.categories.length - 1
                            ? 0
                            : 9,
                      ),
                      child: CategoryCard(
                        category: controller.categories[index],
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 20),
              _SectionTitle(
                title: 'Nearby Restaurant',
                trailing: TextButton(
                  onPressed: () => Navigator.of(context).push<void>(
                    MaterialPageRoute(
                      builder: (_) => RestaurantListScreen(
                        title: 'Nearby Restaurant',
                        restaurants: controller.nearbyRestaurants,
                      ),
                    ),
                  ),
                  child: Text(
                    'View All',
                    style: TextHelper.textbutton.copyWith(
                      color: AppColors.primary,
                      decoration: TextDecoration.underline,
                      decorationColor: AppColors.primary,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              ...controller.nearbyRestaurants.map(
                (restaurant) => Padding(
                  padding: const EdgeInsets.only(bottom: 11),
                  child: RestaurantCard(
                    restaurant: restaurant,
                    onTap: () => Get.toNamed(
                      AppRoutes.restaurantDetails,
                      arguments: restaurant,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              _SectionTitle(
                title: 'Popular Restaurants',
                trailing: TextButton(
                  onPressed: () => Navigator.of(context).push<void>(
                    MaterialPageRoute(
                      builder: (_) => RestaurantListScreen(
                        title: 'Popular Restaurant',
                        restaurants: controller.popularRestaurants,
                      ),
                    ),
                  ),
                  child: Text(
                    'View All',
                    style: TextHelper.textbutton.copyWith(
                      color: AppColors.primary,
                      decoration: TextDecoration.underline,
                      decorationColor: AppColors.primary,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              ...controller.popularRestaurants.map(
                (restaurant) => Padding(
                  padding: const EdgeInsets.only(bottom: 11),
                  child: RestaurantCard(
                    restaurant: restaurant,
                    onTap: () => Get.toNamed(
                      AppRoutes.restaurantDetails,
                      arguments: restaurant,
                    ),
                  ),
                ),
              ),
            ]),
          ),
        ),
      ],
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({required this.controller});

  final HomeController controller;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      child: TextField(
        controller: controller.searchController,
        onChanged: controller.onSearchChanged,
        style: TextHelper.textbutton,
        decoration: InputDecoration(
          hintText: 'Search for restaurants, food...',
          hintStyle: TextHelper.textbutton.copyWith(
            color: AppColors.textsecondary,
          ),
          filled: true,
          fillColor: Colors.white,
          prefixIcon: const Icon(
            Icons.search_rounded,
            size: 19,
            color: AppColors.textsecondary,
          ),
          suffixIcon: const Icon(
            Icons.tune_rounded,
            size: 20,
            color: AppColors.textPrimary,
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 10),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(24),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(24),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, required this.trailing});

  final String title;
  final Widget trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(title, style: TextHelper.heading6)),
        trailing,
      ],
    );
  }
}
