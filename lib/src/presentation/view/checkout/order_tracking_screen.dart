import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:delivery/src/core/utils/navigation/app_routes.dart';
import 'package:delivery/src/core/widgets/common_app_bar.dart';
import 'package:delivery/src/presentation/controller/home_controller.dart';
import 'package:delivery/src/presentation/view/checkout/live_tracking_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderTrackingScreen extends StatelessWidget {
  const OrderTrackingScreen({super.key});

  void _backToHome() {
    if (Get.isRegistered<HomeController>()) {
      Get.find<HomeController>().selectNavigationItem(0);
      Get.until(
        (route) =>
            route.settings.name == AppRoutes.mainNavigation || route.isFirst,
      );
      return;
    }
    Get.offAllNamed<void>(AppRoutes.mainNavigation, arguments: 0);
  }

  static const _steps = [
    _TrackingData(title: 'Order confirmed', subtitle: '8 June 2026, 11:00pm'),
    _TrackingData(title: 'Order Packed', subtitle: '8 June 2026, 7:00pm'),
    _TrackingData(title: 'Order Shipped', subtitle: '8 June 2026, 11:00pm'),
    _TrackingData(
      title: 'Out of delivery',
      subtitle: 'On the way to deliver\nyour order',
    ),
    _TrackingData(
      title: 'Delivered',
      subtitle: 'Expected by 10 June\n2026',
      isDelivery: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CommonAppBar(title: 'Order Tracking', onBack: _backToHome),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Order ID #1025',
                          key: const Key('trackingOrderId'),
                          style: TextHelper.heading2.copyWith(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Placed on 8 June 2026, 10:30pm',
                          style: TextHelper.textbutton.copyWith(
                            fontSize: 10,
                            fontWeight: FontWeight.w400,
                            color: AppColors.textsecondary.withValues(
                              alpha: .65,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  FilledButton.icon(
                    key: const Key('timelineTrackMapButton'),
                    onPressed: () => Navigator.of(context).push<void>(
                      MaterialPageRoute(
                        builder: (_) => const LiveTrackingScreen(),
                      ),
                    ),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.secondary,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(0, 30),
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      visualDensity: VisualDensity.compact,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    icon: const Icon(Icons.my_location_rounded, size: 11),
                    iconAlignment: IconAlignment.end,
                    label: Text(
                      'Track Order',
                      style: TextHelper.textbutton.copyWith(
                        fontSize: 9,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              ...List.generate(
                _steps.length,
                (index) => _TrackingStep(
                  data: _steps[index],
                  isLast: index == _steps.length - 1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TrackingData {
  const _TrackingData({
    required this.title,
    required this.subtitle,
    this.isDelivery = false,
  });

  final String title;
  final String subtitle;
  final bool isDelivery;
}

class _TrackingStep extends StatelessWidget {
  const _TrackingStep({required this.data, required this.isLast});

  final _TrackingData data;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final color = data.isDelivery
        ? const Color(0xFF43C915)
        : AppColors.secondary;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 24,
            child: Column(
              children: [
                Container(
                  key: Key('trackingStep_${data.title}'),
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    color: data.isDelivery ? Colors.transparent : color,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    data.isDelivery
                        ? Icons.local_shipping_outlined
                        : Icons.check_rounded,
                    size: data.isDelivery ? 20 : 14,
                    color: data.isDelivery ? color : Colors.white,
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 1,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      color: AppColors.secondary.withValues(alpha: .28),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 29),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.title,
                    style: TextHelper.heading2.copyWith(
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    data.subtitle,
                    style: TextHelper.textbutton.copyWith(
                      fontSize: 9,
                      height: 1.35,
                      fontWeight: FontWeight.w400,
                      color: AppColors.textsecondary.withValues(alpha: .65),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
