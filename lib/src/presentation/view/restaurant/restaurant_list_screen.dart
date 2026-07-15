import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:delivery/src/core/utils/navigation/app_routes.dart';
import 'package:delivery/src/core/widgets/common_app_bar.dart';
import 'package:delivery/src/presentation/controller/home_controller.dart';
import 'package:delivery/src/presentation/view/home/widgets/restaurant_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RestaurantListScreen extends StatelessWidget {
  const RestaurantListScreen({
    required this.title,
    required this.restaurants,
    super.key,
    this.showBackButton = true,
    this.onBack,
  });

  final String title;
  final List<HomeRestaurant> restaurants;
  final bool showBackButton;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: Key('restaurantList-$title'),
      backgroundColor: AppColors.background,
      appBar: CommonAppBar(
        title: title,
        showBackButton: showBackButton,
        onBack: onBack,
      ),
      body: SafeArea(
        top: false,
        child: ListView.separated(
          padding: const EdgeInsets.fromLTRB(22, 18, 22, 28),
          itemCount: restaurants.length + 1,
          separatorBuilder: (_, index) =>
              SizedBox(height: index == 0 ? 12 : 14),
          itemBuilder: (context, index) {
            if (index == 0) {
              return Text(
                'Showing Restaurants within 700M',
                style: TextHelper.textbutton.copyWith(
                  color: AppColors.secondary,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              );
            }

            final restaurant = restaurants[index - 1];
            return RestaurantCard(
              restaurant: restaurant,
              onTap: () => Get.toNamed(
                AppRoutes.restaurantDetails,
                arguments: restaurant,
              ),
            );
          },
        ),
      ),
    );
  }
}
