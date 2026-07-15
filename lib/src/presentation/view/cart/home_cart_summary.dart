import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:delivery/src/presentation/controller/cart_controller.dart';
import 'package:delivery/src/presentation/view/checkout/checkout_screen.dart';
import 'package:delivery/src/presentation/view/splash/splash_screen.dart';
import 'package:flutter/material.dart';

class HomeCartSummary extends StatelessWidget {
  const HomeCartSummary({
    required this.controller,
    required this.onViewMenu,
    super.key,
  });

  final CartController controller;
  final VoidCallback onViewMenu;

  @override
  Widget build(BuildContext context) {
    final firstItem = controller.items.first;
    final itemCount = controller.items.fold<int>(
      0,
      (total, item) => total + item.quantity,
    );

    return Container(
      key: const Key('homeCartSummary'),
      height: 78,
      margin: const EdgeInsets.fromLTRB(6, 4, 6, 5),
      padding: const EdgeInsets.fromLTRB(8, 7, 6, 7),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .12),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: SizedBox(
              width: 52,
              height: 52,
              child: EmbeddedSvgAsset(firstItem.image, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: FittedBox(
              alignment: Alignment.centerLeft,
              fit: BoxFit.scaleDown,
              child: SizedBox(
                width: 110,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      firstItem.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextHelper.heading2.copyWith(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Quick Bite Restaurant',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextHelper.textbutton.copyWith(
                        fontSize: 9,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textsecondary,
                      ),
                    ),
                    const SizedBox(height: 1),
                    InkWell(
                      key: const Key('homeViewFullMenuButton'),
                      onTap: onViewMenu,
                      child: Text(
                        'View Full Menu',
                        style: TextHelper.textbutton.copyWith(
                          fontSize: 9,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 6),
          SizedBox(
            width: 94,
            height: 54,
            child: FilledButton(
              key: const Key('homeCartCheckoutButton'),
              onPressed: () => Navigator.of(context).push<void>(
                MaterialPageRoute(builder: (_) => const CheckoutScreen()),
              ),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                backgroundColor: AppColors.success,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(9),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '$itemCount ${itemCount == 1 ? 'item' : 'items'} | ₹${controller.totalAmount}',
                    maxLines: 1,
                    style: TextHelper.textbutton.copyWith(
                      fontSize: 9,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Checkout',
                    style: TextHelper.heading2.copyWith(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 3),
          IconButton(
            key: const Key('clearHomeCartButton'),
            tooltip: 'Clear cart',
            onPressed: controller.clearCart,
            visualDensity: VisualDensity.compact,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints.tightFor(width: 32, height: 44),
            icon: const Icon(
              Icons.delete_outline_rounded,
              size: 20,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}
