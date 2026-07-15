import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:delivery/src/core/widgets/common_app_bar.dart';
import 'package:delivery/src/presentation/view/checkout/checkout_screen.dart';
import 'package:flutter/material.dart';

class ViewOrderScreen extends StatelessWidget {
  const ViewOrderScreen({
    required this.orderName,
    required this.price,
    super.key,
  });

  final String orderName;
  final int price;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CommonAppBar(
        title: 'View Orders',
        onBack: () => Navigator.of(context).pop(),
      ),
      body: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: ListView(
                  children: [
                    _DetailsCard(
                      title: 'Order Details',
                      child: Column(
                        children: [
                          const _DetailLine(label: 'Order ID', value: '#1025'),
                          const Divider(height: 26),
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Item', style: _labelStyle),
                                    const SizedBox(height: 6),
                                    Text(orderName, style: _valueStyle),
                                  ],
                                ),
                              ),
                              Text('₹$price', style: _valueStyle),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    _DetailsCard(
                      title: 'Delivery Address',
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Priya', style: _valueStyle),
                          const SizedBox(height: 6),
                          Text(
                            '123, Anna nagar, Chennai\nTamil Nadu-6410024',
                            style: _valueStyle.copyWith(height: 1.45),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    _DetailsCard(
                      title: 'Payment Summary',
                      child: Column(
                        children: [
                          const _DetailLine(
                            label: 'Payment Method',
                            value: 'UPI',
                          ),
                          const Divider(height: 26),
                          _DetailLine(
                            label: 'Total Amount',
                            value: '₹$price',
                            emphasizeValue: true,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: FilledButton(
                  key: const Key('reorderButton'),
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
                    'Re-Order',
                    style: TextHelper.button2.copyWith(
                      color: Colors.white,
                      fontSize: 17,
                    ),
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

TextStyle get _labelStyle =>
    TextHelper.heading2.copyWith(fontSize: 14, fontWeight: FontWeight.w500);
TextStyle get _valueStyle => TextHelper.heading2.copyWith(fontSize: 13);
TextStyle get _sectionStyle =>
    TextHelper.heading2.copyWith(fontSize: 15, fontWeight: FontWeight.w600);

class _DetailsCard extends StatelessWidget {
  const _DetailsCard({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.secondary.withValues(alpha: .2)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .04),
            blurRadius: 7,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: _sectionStyle),
          const SizedBox(height: 13),
          child,
        ],
      ),
    );
  }
}

class _DetailLine extends StatelessWidget {
  const _DetailLine({
    required this.label,
    required this.value,
    this.emphasizeValue = false,
  });

  final String label;
  final String value;
  final bool emphasizeValue;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(label, style: _labelStyle)),
        Text(
          value,
          style: _valueStyle.copyWith(
            color: emphasizeValue ? AppColors.secondary : null,
            fontWeight: emphasizeValue ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
