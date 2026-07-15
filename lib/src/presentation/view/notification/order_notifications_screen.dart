import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:delivery/src/core/widgets/common_app_bar.dart';
import 'package:flutter/material.dart';

class OrderNotificationsScreen extends StatelessWidget {
  const OrderNotificationsScreen({super.key});

  static const _today = [
    _NotificationData(
      icon: Icons.receipt_long_rounded,
      title: 'Order confirmed',
      message: 'Your order #1025 has been confirmed by the restaurant.',
      time: '10:30 AM',
      unread: true,
    ),
    _NotificationData(
      icon: Icons.restaurant_rounded,
      title: 'Order is being prepared',
      message: 'The restaurant has started preparing your food.',
      time: '10:34 AM',
      unread: true,
    ),
    _NotificationData(
      icon: Icons.delivery_dining_rounded,
      title: 'Delivery partner assigned',
      message: 'Your delivery partner is on the way to the restaurant.',
      time: '10:42 AM',
    ),
  ];

  static const _earlier = [
    _NotificationData(
      icon: Icons.local_offer_outlined,
      title: '20% off your next order',
      message: 'Order your favourites today and enjoy this special offer.',
      time: 'Yesterday',
    ),
    _NotificationData(
      icon: Icons.check_circle_outline_rounded,
      title: 'Order delivered',
      message: 'Your previous order was delivered successfully.',
      time: '8 June',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const Key('orderNotificationsScreen'),
      backgroundColor: AppColors.background,
      appBar: const CommonAppBar(title: 'Notifications'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 20, 18, 28),
        children: [
          _Section(title: 'Today', notifications: _today),
          const SizedBox(height: 24),
          _Section(title: 'Earlier', notifications: _earlier),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.notifications});

  final String title;
  final List<_NotificationData> notifications;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextHelper.heading2.copyWith(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 10),
        ...notifications.map(
          (notification) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _NotificationCard(data: notification),
          ),
        ),
      ],
    );
  }
}

class _NotificationCard extends StatelessWidget {
  const _NotificationCard({required this.data});

  final _NotificationData data;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(
          color: data.unread
              ? AppColors.secondary.withValues(alpha: .24)
              : Colors.black.withValues(alpha: .06),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: AppColors.secondary.withValues(alpha: .10),
              shape: BoxShape.circle,
            ),
            child: Icon(data.icon, size: 21, color: AppColors.secondary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        data.title,
                        style: TextHelper.heading2.copyWith(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    if (data.unread)
                      Container(
                        width: 7,
                        height: 7,
                        decoration: const BoxDecoration(
                          color: AppColors.secondary2,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 5),
                Text(
                  data.message,
                  style: TextHelper.textbutton.copyWith(
                    height: 1.35,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textsecondary,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  data.time,
                  style: TextHelper.textbutton.copyWith(
                    fontSize: 9,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textsecondary.withValues(alpha: .65),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NotificationData {
  const _NotificationData({
    required this.icon,
    required this.title,
    required this.message,
    required this.time,
    this.unread = false,
  });

  final IconData icon;
  final String title;
  final String message;
  final String time;
  final bool unread;
}
