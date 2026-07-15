import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/constant/app_image.dart';
import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:delivery/src/core/widgets/common_app_bar.dart';
import 'package:delivery/src/presentation/view/checkout/live_tracking_screen.dart';
import 'package:delivery/src/presentation/view/orders/view_order_screen.dart';
import 'package:delivery/src/presentation/view/splash/splash_screen.dart';
import 'package:flutter/material.dart';

class MyOrdersScreen extends StatelessWidget {
  const MyOrdersScreen({super.key});

  static const _orders = [
    _OrderItem(
      id: 'IBQ12345',
      name: 'Chilly Noodles',
      price: 180,
      image: popularNoodles,
      status: 'Not yet delivered',
      statusColor: Color(0xFFE65487),
      date: 'Today, 1:00 AM',
      canTrack: true,
    ),
    _OrderItem(
      id: 'IBQ12345',
      name: 'Veg Pizza',
      price: 240,
      image: foodPizza,
      status: 'Delivered',
      statusColor: Color(0xFF46B96B),
      date: 'Yesterday, 11:45 AM',
    ),
    _OrderItem(
      id: 'IBQ12345',
      name: 'Chicken Mandi',
      price: 480,
      image: foodBiryani,
      status: 'Cancelled',
      statusColor: Color(0xFFE65487),
      date: '2 days ago',
    ),
    _OrderItem(
      id: 'IBQ12345',
      name: 'Chilly Noodles',
      price: 180,
      image: popularNoodles,
      status: 'Not yet delivered',
      statusColor: Color(0xFFE65487),
      date: 'Today, 1:00 AM',
    ),
    _OrderItem(
      id: 'IBQ12345',
      name: 'Veg Pizza',
      price: 240,
      image: foodPizza,
      status: 'Delivered',
      statusColor: Color(0xFF46B96B),
      date: 'Yesterday, 11:45 AM',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CommonAppBar(
        title: 'My Orders',
        onBack: () => Navigator.of(context).pop(),
      ),
      body: SafeArea(
        top: false,
        child: ListView.separated(
          key: const Key('myOrdersList'),
          padding: const EdgeInsets.fromLTRB(20, 22, 20, 28),
          itemCount: _orders.length,
          separatorBuilder: (_, _) => const SizedBox(height: 14),
          itemBuilder: (context, index) => _OrderCard(
            order: _orders[index],
            index: index,
            onView: () => Navigator.of(context).push<void>(
              MaterialPageRoute(
                builder: (_) => ViewOrderScreen(
                  orderName: _orders[index].name,
                  price: _orders[index].price,
                ),
              ),
            ),
            onTrack: _orders[index].canTrack
                ? () => Navigator.of(context).push<void>(
                    MaterialPageRoute(
                      builder: (_) => const LiveTrackingScreen(),
                    ),
                  )
                : null,
          ),
        ),
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  const _OrderCard({
    required this.order,
    required this.index,
    required this.onView,
    this.onTrack,
  });

  final _OrderItem order;
  final int index;
  final VoidCallback onView;
  final VoidCallback? onTrack;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 116,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(9),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .06),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(7),
            child: SizedBox(
              width: 88,
              height: 96,
              child: EmbeddedSvgAsset(order.image, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  order.id,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextHelper.heading2.copyWith(
                    fontSize: 14,
                    height: 1,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  order.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextHelper.textbutton.copyWith(
                    fontSize: 12,
                    height: 1,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  order.status,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextHelper.textbutton.copyWith(
                    fontSize: 11,
                    height: 1,
                    fontWeight: FontWeight.w400,
                    color: order.statusColor,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  order.date,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextHelper.textbutton.copyWith(
                    fontSize: 9,
                    height: 1,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textsecondary.withValues(alpha: .55),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 68,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '₹${order.price}',
                  style: TextHelper.textbutton.copyWith(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                _OrderActionButton(
                  key: Key('viewOrderButton_$index'),
                  label: 'View',
                  onPressed: onView,
                  filled: true,
                ),
                if (onTrack != null) ...[
                  const SizedBox(height: 4),
                  _OrderActionButton(
                    key: Key('trackOrderButton_$index'),
                    label: 'Track Order',
                    onPressed: onTrack!,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderActionButton extends StatelessWidget {
  const _OrderActionButton({
    required this.label,
    required this.onPressed,
    this.filled = false,
    super.key,
  });

  final String label;
  final VoidCallback onPressed;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 68,
      height: 28,
      child: filled
          ? FilledButton(
              onPressed: onPressed,
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFE77CA1),
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              child: Text(
                label,
                style: TextHelper.textbutton.copyWith(
                  fontSize: 9,
                  color: Colors.white,
                ),
              ),
            )
          : OutlinedButton(
              onPressed: onPressed,
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.secondary,
                padding: EdgeInsets.zero,
                side: const BorderSide(color: AppColors.secondary),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              child: Text(
                label,
                style: TextHelper.textbutton.copyWith(
                  fontSize: 9,
                  color: AppColors.secondary,
                ),
              ),
            ),
    );
  }
}

class _OrderItem {
  const _OrderItem({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.status,
    required this.statusColor,
    required this.date,
    this.canTrack = false,
  });

  final String id;
  final String name;
  final int price;
  final String image;
  final String status;
  final Color statusColor;
  final String date;
  final bool canTrack;
}
