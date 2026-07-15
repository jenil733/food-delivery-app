import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/constant/app_image.dart';
import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:delivery/src/core/widgets/common_app_bar.dart';
import 'package:delivery/src/presentation/controller/cart_controller.dart';
import 'package:delivery/src/presentation/view/checkout/checkout_screen.dart';
import 'package:delivery/src/presentation/view/splash/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({required this.onContinueOrdering, super.key});

  final VoidCallback onContinueOrdering;

  CartController _controller() {
    if (Get.isRegistered<CartController>()) {
      return Get.find<CartController>();
    }
    return Get.put<CartController>(CartController());
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller();
    return Obx(
      () => Scaffold(
        backgroundColor: AppColors.background,
        appBar: CommonAppBar(title: 'Cart', onBack: onContinueOrdering),
        body: SafeArea(
          top: false,
          child: controller.items.isEmpty
              ? const _EmptyCart()
              : _FilledCart(controller: controller),
        ),
      ),
    );
  }
}

class _FilledCart extends StatelessWidget {
  const _FilledCart({required this.controller});

  final CartController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 22),
      child: Column(
        children: [
          Expanded(
            child: ListView.separated(
              key: const Key('filledCartList'),
              itemCount: controller.items.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) => _CartItemCard(
                key: Key('cartItemCard_$index'),
                item: controller.items[index],
                onIncrease: () => controller.increaseQuantity(index),
                onDecrease: () => controller.decreaseQuantity(index),
                onRemove: () => controller.removeItem(index),
              ),
            ),
          ),
          const SizedBox(height: 18),
          _CartCheckoutCard(controller: controller),
        ],
      ),
    );
  }
}

class _CartCheckoutCard extends StatelessWidget {
  const _CartCheckoutCard({required this.controller});

  final CartController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      key: const Key('cartCheckoutSummaryCard'),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(color: AppColors.secondary.withValues(alpha: .28)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .04),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Total Amount',
                  style: TextHelper.heading2.copyWith(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                '₹${controller.totalAmount}',
                key: const Key('cartTotalAmount'),
                style: TextHelper.heading2.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.secondary,
                ),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(height: 1),
          ),
          SizedBox(
            width: double.infinity,
            height: 46,
            child: FilledButton(
              key: const Key('cartCheckoutButton'),
              onPressed: () => Navigator.of(context).push<void>(
                MaterialPageRoute(builder: (_) => const CheckoutScreen()),
              ),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.secondary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              child: Text(
                'Proceed to checkout',
                style: TextHelper.button2.copyWith(
                  color: Colors.white,
                  fontSize: 15,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CartItemCard extends StatelessWidget {
  const _CartItemCard({
    required this.item,
    required this.onIncrease,
    required this.onDecrease,
    required this.onRemove,
    super.key,
  });

  final CartItem item;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;
  final VoidCallback onRemove;

  Future<void> _confirmRemove(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        key: const Key('removeCartItemDialog'),
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        title: Text(
          'Remove Item?',
          textAlign: TextAlign.center,
          style: TextHelper.heading2.copyWith(
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Text(
          'Are you sure you want to remove ${item.name} from your cart?',
          textAlign: TextAlign.center,
          style: TextHelper.textbutton.copyWith(
            fontSize: 12,
            fontWeight: FontWeight.w400,
          ),
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          OutlinedButton(
            key: const Key('cancelRemoveCartItemButton'),
            onPressed: () => Navigator.of(dialogContext).pop(false),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.secondary,
              side: const BorderSide(color: AppColors.secondary),
            ),
            child: const Text('Cancel'),
          ),
          FilledButton(
            key: const Key('confirmRemoveCartItemButton'),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.secondary,
              foregroundColor: Colors.white,
            ),
            child: const Text('Remove'),
          ),
        ],
      ),
    );

    if (confirmed == true) onRemove();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 98,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .05),
            blurRadius: 7,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(7),
            child: SizedBox(
              width: 82,
              height: 78,
              child: EmbeddedSvgAsset(item.image, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  item.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextHelper.heading2.copyWith(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  '₹${item.price}',
                  style: TextHelper.textbutton.copyWith(fontSize: 11),
                ),
                const SizedBox(height: 9),
                Container(
                  height: 26,
                  decoration: BoxDecoration(
                    color: AppColors.secondary,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _QuantityButton(
                        key: Key('decreaseCartItem_${item.name}'),
                        icon: Icons.remove_rounded,
                        onPressed: onDecrease,
                      ),
                      SizedBox(
                        width: 27,
                        child: Text(
                          '${item.quantity}',
                          key: Key('cartQuantity_${item.name}'),
                          textAlign: TextAlign.center,
                          style: TextHelper.textbutton.copyWith(
                            fontSize: 11,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      _QuantityButton(
                        key: Key('increaseCartItem_${item.name}'),
                        icon: Icons.add_rounded,
                        onPressed: onIncrease,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            key: Key('removeCartItem_${item.name}'),
            tooltip: 'Remove ${item.name}',
            onPressed: () => _confirmRemove(context),
            visualDensity: VisualDensity.compact,
            icon: const Icon(Icons.delete_rounded, size: 20, color: Colors.red),
          ),
        ],
      ),
    );
  }
}

class _QuantityButton extends StatelessWidget {
  const _QuantityButton({
    required this.icon,
    required this.onPressed,
    super.key,
  });

  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: SizedBox(
        width: 27,
        height: 26,
        child: Icon(icon, size: 14, color: Colors.white),
      ),
    );
  }
}

class _EmptyCart extends StatelessWidget {
  const _EmptyCart();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(
              key: Key('emptyCartIllustration'),
              width: 150,
              height: 150,
              child: EmbeddedSvgAsset(emptyCartImage, fit: BoxFit.contain),
            ),
            const SizedBox(height: 32),
            Text(
              'Your Cart Is Empty !',
              key: const Key('emptyCartMessage'),
              style: TextHelper.heading2.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 9),
            Text(
              'Your perfect look starts here',
              style: TextHelper.heading2.copyWith(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.secondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
