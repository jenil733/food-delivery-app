import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:delivery/src/core/widgets/rating_stars.dart';
import 'package:delivery/src/presentation/controller/category_menu_controller.dart';
import 'package:delivery/src/presentation/view/splash/splash_screen.dart';
import 'package:flutter/material.dart';

class CategoryDishCard extends StatelessWidget {
  const CategoryDishCard({
    required this.dish,
    required this.quantity,
    required this.onIncrease,
    required this.onDecrease,
    required this.onTap,
    super.key,
  });

  final CategoryDish dish;
  final int quantity;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 98,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(7),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF8C746E).withValues(alpha: 0.12),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            SizedBox(
              width: 92,
              child: EmbeddedSvgAsset(
                dish.image,
                width: 82,
                height: 72,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(width: 5),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(0, 7, 10, 7),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      dish.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextHelper.heading2.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '₹ ${dish.price}',
                      style: TextHelper.textbutton2.copyWith(fontSize: 14),
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        const RatingStars(rating: 4.5, size: 11),
                        const Spacer(),
                        _DishQuantityButton(
                          dishName: dish.name,
                          quantity: quantity,
                          onIncrease: onIncrease,
                          onDecrease: onDecrease,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DishQuantityButton extends StatelessWidget {
  const _DishQuantityButton({
    required this.dishName,
    required this.quantity,
    required this.onIncrease,
    required this.onDecrease,
  });

  final String dishName;
  final int quantity;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;

  @override
  Widget build(BuildContext context) {
    if (quantity == 0) {
      return SizedBox(
        height: 30,
        child: FilledButton(
          key: Key('addDish_$dishName'),
          onPressed: onIncrease,
          style: FilledButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 13),
            backgroundColor: AppColors.secondary,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5),
            ),
          ),
          child: Text(
            'Add +',
            style: TextHelper.textbutton.copyWith(
              fontSize: 13,
              color: Colors.white,
            ),
          ),
        ),
      );
    }

    return Container(
      key: Key('dishQuantity_$dishName'),
      height: 30,
      decoration: BoxDecoration(
        color: AppColors.secondary,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _QuantityAction(
            key: Key('decreaseDish_$dishName'),
            icon: Icons.remove_rounded,
            onTap: onDecrease,
          ),
          SizedBox(
            width: 25,
            child: Text(
              '$quantity',
              textAlign: TextAlign.center,
              style: TextHelper.heading1.copyWith(
                fontSize: 14,
                color: Colors.white,
              ),
            ),
          ),
          _QuantityAction(
            key: Key('increaseDish_$dishName'),
            icon: Icons.add_rounded,
            onTap: onIncrease,
          ),
        ],
      ),
    );
  }
}

class _QuantityAction extends StatelessWidget {
  const _QuantityAction({required this.icon, required this.onTap, super.key});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(5),
      child: SizedBox(
        width: 27,
        height: 30,
        child: Icon(icon, size: 18, color: Colors.white),
      ),
    );
  }
}
