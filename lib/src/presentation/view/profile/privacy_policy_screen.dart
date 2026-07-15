import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:delivery/src/core/widgets/common_app_bar.dart';
import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CommonAppBar(
        title: 'Privacy Policy',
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
                'Condition & Attending',
                style: TextHelper.heading2.copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppColors.secondary,
                ),
              ),
              const SizedBox(height: 18),
              Text(
                'At Quick Bite, we value your privacy and are committed to protecting the personal information you share with us. This policy explains how we collect, use, store, and safeguard your information when you use our food delivery application.',
                style: _bodyStyle,
              ),
              const SizedBox(height: 18),
              Text(
                'We may collect your name, phone number, delivery address, order history, payment preference, and device location when you choose to enable live delivery tracking. This information is used only to process orders, deliver food, provide support, and improve your experience.',
                style: _bodyStyle,
              ),
              const SizedBox(height: 18),
              Text(
                'We do not sell your personal information. Information may be shared only with restaurants, delivery partners, payment providers, and trusted services when required to complete your order or comply with applicable law.',
                style: _bodyStyle,
              ),
              const SizedBox(height: 18),
              Text(
                'You can update your profile and saved addresses at any time. You may also contact our support team to request access to, correction of, or deletion of your personal information.',
                style: _bodyStyle,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

TextStyle get _bodyStyle => TextHelper.textbutton.copyWith(
  fontSize: 12,
  height: 1.55,
  fontWeight: FontWeight.w400,
);
