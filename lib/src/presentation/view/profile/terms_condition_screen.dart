import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:delivery/src/core/widgets/common_app_bar.dart';
import 'package:flutter/material.dart';

class TermsConditionScreen extends StatelessWidget {
  const TermsConditionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CommonAppBar(
        title: 'Terms and Condition',
        onBack: () => Navigator.of(context).pop(),
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 22, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Terms & Uses',
                style: TextHelper.heading2.copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppColors.secondary,
                ),
              ),
              const SizedBox(height: 18),
              Text(
                'By accessing or using Quick Bite, you agree to these terms and conditions. You must provide accurate account, contact, delivery, and payment information when placing an order.',
                style: _termsBodyStyle,
              ),
              const SizedBox(height: 18),
              Text(
                'Restaurant availability, menu items, prices, preparation times, and delivery estimates may change. An order is confirmed only after it has been accepted by the restaurant. You are responsible for reviewing the order and delivery address before payment.',
                style: _termsBodyStyle,
              ),
              const SizedBox(height: 18),
              Text(
                'Cancellation and refund eligibility depend on the order status and restaurant policy. Orders that have already been prepared or dispatched may not be cancelled. Approved refunds will be returned through the original payment method.',
                style: _termsBodyStyle,
              ),
              const SizedBox(height: 18),
              Text(
                'You agree not to misuse the application, interfere with its operation, submit fraudulent orders, or violate the rights of restaurants, delivery partners, or other users. We may restrict access where these terms are breached.',
                style: _termsBodyStyle,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

TextStyle get _termsBodyStyle => TextHelper.textbutton.copyWith(
  fontSize: 12,
  height: 1.55,
  fontWeight: FontWeight.w400,
);
