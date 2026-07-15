import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:delivery/src/core/utils/helper/app_toast.dart';
import 'package:delivery/src/core/utils/navigation/app_routes.dart';
import 'package:delivery/src/core/widgets/rating_stars.dart';
import 'package:delivery/src/presentation/controller/cart_controller.dart';
import 'package:delivery/src/presentation/controller/food_detail_controller.dart';
import 'package:delivery/src/presentation/view/splash/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FoodDetailScreen extends GetView<FoodDetailController> {
  const FoodDetailScreen({super.key});

  CartController _cart() => Get.isRegistered<CartController>()
      ? Get.find<CartController>()
      : Get.put<CartController>(CartController(), permanent: true);

  void _addToCart() {
    final cart = _cart();
    cart.addItem(
      name: controller.food.name,
      image: controller.food.image,
      price: controller.food.price,
    );
    AppToast.success('Added to cart', '${controller.food.name} added to cart');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(12),
                    ),
                    child: SizedBox(
                      width: double.infinity,
                      height: 235,
                      child: EmbeddedSvgAsset(
                        controller.food.image,
                        width: double.infinity,
                        height: 235,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    left: 10,
                    top: 10,
                    child: Material(
                      color: Colors.white,
                      shape: const CircleBorder(),
                      child: IconButton(
                        onPressed: Get.back<void>,
                        icon: const Icon(Icons.arrow_back_rounded),
                        iconSize: 20,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 18),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            controller.food.name,
                            style: TextHelper.heading1.copyWith(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        Text(
                          '₹ ${controller.food.price}',
                          style: TextHelper.textbutton2,
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    RatingStars(rating: controller.food.rating, size: 15),
                    const SizedBox(height: 18),
                    Text(
                      'Description',
                      style: TextHelper.heading2.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Text(
                      'A fragrant and flavorful dish made with tender chicken, aromatic spices, and perfectly cooked basmati rice. A timeless favorite, it offers a rich blend of taste and tradition in every delicious bite.',
                      style: TextHelper.textbutton.copyWith(
                        fontSize: 10,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textsecondary,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Customizations',
                      style: TextHelper.heading2.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Spice Level',
                      style: TextHelper.textbutton.copyWith(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Obx(
                      () => Wrap(
                        spacing: 9,
                        children: ['Mild', 'Medium', 'Hot'].map((level) {
                          final selected =
                              controller.selectedSpiceLevel.value == level;
                          return ChoiceChip(
                            label: Text(level),
                            selected: selected,
                            onSelected: (_) =>
                                controller.selectSpiceLevel(level),
                            labelStyle: TextHelper.textbutton.copyWith(
                              fontSize: 12,
                              color: selected
                                  ? Colors.white
                                  : AppColors.textPrimary,
                            ),
                            selectedColor: AppColors.secondary,
                            backgroundColor: Colors.white,
                            side: const BorderSide(color: AppColors.secondary),
                            showCheckmark: false,
                            visualDensity: VisualDensity.compact,
                          );
                        }).toList(),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      'Add Ons',
                      style: TextHelper.heading2.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Obx(
                      () => Column(
                        children: [
                          _AddOnRow(
                            title: 'Extra Chicken',
                            price: 50,
                            value: controller.extraChicken.value,
                            onChanged: controller.toggleExtraChicken,
                          ),
                          _AddOnRow(
                            title: 'Raita',
                            price: 25,
                            value: controller.raita.value,
                            onChanged: controller.toggleRaita,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 52),
                    SizedBox(
                      width: double.infinity,
                      height: 42,
                      child: FilledButton(
                        onPressed: () => Get.toNamed<void>(AppRoutes.checkout),
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.secondary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        child: Text(
                          'Place Order',
                          style: TextHelper.button2.copyWith(
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      height: 42,
                      child: OutlinedButton(
                        key: const Key('addToCartButton'),
                        onPressed: _addToCart,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.secondary,
                          side: const BorderSide(color: AppColors.secondary),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        child: Text('Add to Cart', style: TextHelper.button2),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AddOnRow extends StatelessWidget {
  const _AddOnRow({
    required this.title,
    required this.price,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final int price;
  final bool value;
  final ValueChanged<bool?> onChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 34,
      child: Row(
        children: [
          SizedBox(
            width: 26,
            child: Checkbox(
              value: value,
              onChanged: onChanged,
              activeColor: AppColors.secondary,
              side: const BorderSide(color: AppColors.secondary),
              visualDensity: VisualDensity.compact,
            ),
          ),
          const SizedBox(width: 5),
          Expanded(child: Text(title, style: TextHelper.textbutton)),
          Text('₹$price', style: TextHelper.textbutton),
        ],
      ),
    );
  }
}
