import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:delivery/src/presentation/view/checkout/order_tracking_screen.dart';
import 'package:flutter/material.dart';

class OrderSuccessScreen extends StatelessWidget {
  const OrderSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
          child: Column(
            children: [
              const Spacer(flex: 4),
              Text(
                'Your Order Placed\nSuccessfully',
                key: const Key('orderSuccessMessage'),
                textAlign: TextAlign.center,
                style: TextHelper.heading2.copyWith(
                  fontSize: 16,
                  height: 1.25,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 20),
              Image.asset(
                'assets/images/delivery_rider.png',
                key: const Key('deliveryRiderImage'),
                width: 210,
                height: 190,
                fit: BoxFit.contain,
              ),
              const Spacer(flex: 5),
              SizedBox(
                width: double.infinity,
                height: 44,
                child: FilledButton(
                  key: const Key('trackOrderButton'),
                  onPressed: () => Navigator.of(context).push<void>(
                    MaterialPageRoute(
                      builder: (_) => const OrderTrackingScreen(),
                    ),
                  ),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.secondary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  child: Text(
                    'Track Order',
                    style: TextHelper.button2.copyWith(color: Colors.white),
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
