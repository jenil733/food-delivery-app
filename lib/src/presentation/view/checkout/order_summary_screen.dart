import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/constant/app_image.dart';
import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:delivery/src/core/widgets/common_app_bar.dart';
import 'package:delivery/src/core/widgets/rating_stars.dart';
import 'package:delivery/src/presentation/view/checkout/payment_screen.dart';
import 'package:delivery/src/presentation/view/splash/splash_screen.dart';
import 'package:flutter/material.dart';

class OrderSummaryScreen extends StatelessWidget {
  const OrderSummaryScreen({super.key});

  static const int itemPrice = 120;
  static const int discountPercent = 10;
  static const int total = itemPrice - (itemPrice * discountPercent ~/ 100);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CommonAppBar(
        title: 'Order summary',
        onBack: () => Navigator.of(context).pop(),
      ),
      body: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _OrderSteps(),
              const SizedBox(height: 28),
              Text(
                'Order Summary',
                style: TextHelper.heading2.copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 10),
              const _OrderItemCard(),
              const Spacer(),
              const SizedBox(height: 18),
              const _PaymentSummaryCard(),
            ],
          ),
        ),
      ),
    );
  }
}

class _OrderSteps extends StatelessWidget {
  const _OrderSteps();

  @override
  Widget build(BuildContext context) {
    return const Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _OrderStep(
          icon: Icons.location_on_rounded,
          label: 'Address',
          completed: true,
        ),
        Expanded(child: _StepLine(completed: true)),
        _OrderStep(
          icon: Icons.receipt_long_outlined,
          label: 'Order summary',
          active: true,
        ),
        Expanded(child: _StepLine()),
        _OrderStep(icon: Icons.verified_user_outlined, label: 'Payment'),
      ],
    );
  }
}

class _OrderStep extends StatelessWidget {
  const _OrderStep({
    required this.icon,
    required this.label,
    this.active = false,
    this.completed = false,
  });

  final IconData icon;
  final String label;
  final bool active;
  final bool completed;

  @override
  Widget build(BuildContext context) {
    final highlighted = active || completed;
    final color = highlighted ? AppColors.secondary : AppColors.textPrimary;

    return SizedBox(
      width: 62,
      child: Column(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: highlighted ? AppColors.secondary : Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: color),
            ),
            child: Icon(
              completed ? Icons.check_rounded : icon,
              size: 17,
              color: highlighted ? Colors.white : color,
            ),
          ),
          const SizedBox(height: 7),
          Text(
            label,
            maxLines: 1,
            textAlign: TextAlign.center,
            style: TextHelper.textbutton.copyWith(fontSize: 10),
          ),
        ],
      ),
    );
  }
}

class _StepLine extends StatelessWidget {
  const _StepLine({this.completed = false});

  final bool completed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Container(
        height: 1,
        color: completed
            ? AppColors.secondary
            : AppColors.secondary.withValues(alpha: .35),
      ),
    );
  }
}

class _OrderItemCard extends StatelessWidget {
  const _OrderItemCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      key: const Key('orderItemCard'),
      width: double.infinity,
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: const SizedBox(
              width: 100,
              height: 88,
              child: EmbeddedSvgAsset(
                popularChickenBiryani,
                width: 100,
                height: 88,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Chicken Biriyani',
                  style: TextHelper.heading2.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '₹120',
                  style: TextHelper.heading2.copyWith(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 3),
                const RatingStars(rating: 4.5, size: 13),
                const SizedBox(height: 5),
                Text(
                  'A fragrant biriyani made with tender chicken, aromatic spices and perfectly cooked rice.',
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: TextHelper.textbutton.copyWith(
                    fontSize: 8,
                    height: 1.35,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textsecondary,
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

class _PriceRow extends StatelessWidget {
  const _PriceRow({
    required this.label,
    required this.value,
    this.isTotal = false,
  });

  final String label;
  final String value;
  final bool isTotal;

  @override
  Widget build(BuildContext context) {
    final style = TextHelper.textbutton.copyWith(
      fontSize: 12,
      fontWeight: isTotal ? FontWeight.w600 : FontWeight.w500,
    );
    return Row(
      children: [
        Expanded(child: Text(label, style: style)),
        Text(value, style: style),
      ],
    );
  }
}

class _PaymentSummaryCard extends StatelessWidget {
  const _PaymentSummaryCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      key: const Key('orderPaymentSummaryCard'),
      width: double.infinity,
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
          const _PriceRow(label: 'Chicken Biriyani', value: '₹120'),
          const SizedBox(height: 10),
          const _PriceRow(label: 'Discount', value: '10%'),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 11),
            child: Divider(height: 1),
          ),
          const _PriceRow(label: 'Total', value: '₹108', isTotal: true),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            height: 44,
            child: FilledButton(
              key: const Key('payNowButton'),
              onPressed: () => Navigator.of(context).push<void>(
                MaterialPageRoute(builder: (_) => const PaymentScreen()),
              ),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.secondary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              child: Text(
                'Pay Now',
                style: TextHelper.button2.copyWith(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
