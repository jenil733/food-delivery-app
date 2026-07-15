import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:delivery/src/core/widgets/common_app_bar.dart';
import 'package:delivery/src/presentation/model/delivery_address.dart';
import 'package:delivery/src/presentation/view/checkout/address_form_screen.dart';
import 'package:delivery/src/presentation/view/checkout/order_summary_screen.dart';
import 'package:flutter/material.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  DeliveryAddress _address = const DeliveryAddress(
    fullName: 'John Doe',
    phoneNumber: '9876543210',
    pincode: '624001',
    address: '123, Bharathi street',
    city: 'Chennai',
    state: 'Tamil Nadu',
  );

  Future<void> _openAddressForm({required bool editCurrent}) async {
    final address = await Navigator.of(context).push<DeliveryAddress>(
      MaterialPageRoute(
        builder: (_) =>
            AddressFormScreen(initialAddress: editCurrent ? _address : null),
      ),
    );

    if (address != null && mounted) {
      setState(() => _address = address);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CommonAppBar(title: 'Checkout'),
      body: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _CheckoutSteps(),
              const SizedBox(height: 28),
              Text(
                'Delivery Address',
                style: TextHelper.heading2.copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 10),
              _AddressCard(
                address: _address,
                onChange: () => _openAddressForm(editCurrent: true),
              ),
              const SizedBox(height: 20),
              Center(
                child: SizedBox(
                  height: 38,
                  child: FilledButton(
                    onPressed: () => _openAddressForm(editCurrent: false),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.secondary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    child: Text(
                      'Add new Address',
                      style: TextHelper.textbutton.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 44,
                child: FilledButton(
                  key: const Key('checkoutContinueButton'),
                  onPressed: () => Navigator.of(context).push<void>(
                    MaterialPageRoute(
                      builder: (_) => const OrderSummaryScreen(),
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
                    'Continue',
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

class _CheckoutSteps extends StatelessWidget {
  const _CheckoutSteps();

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _CheckoutStep(
          icon: Icons.location_on_rounded,
          label: 'Address',
          active: true,
        ),
        const Expanded(child: _StepLine()),
        const _CheckoutStep(
          icon: Icons.receipt_long_outlined,
          label: 'Order summary',
        ),
        const Expanded(child: _StepLine()),
        const _CheckoutStep(
          icon: Icons.verified_user_outlined,
          label: 'Payment',
        ),
      ],
    );
  }
}

class _CheckoutStep extends StatelessWidget {
  const _CheckoutStep({
    required this.icon,
    required this.label,
    this.active = false,
  });

  final IconData icon;
  final String label;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final color = active ? AppColors.secondary : AppColors.textPrimary;

    return SizedBox(
      width: 62,
      child: Column(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: active ? AppColors.secondary : Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: color),
            ),
            child: Icon(icon, size: 17, color: active ? Colors.white : color),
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
  const _StepLine();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Container(
        height: 1,
        color: AppColors.secondary.withValues(alpha: 0.35),
      ),
    );
  }
}

class _AddressCard extends StatelessWidget {
  const _AddressCard({required this.address, required this.onChange});

  final DeliveryAddress address;
  final VoidCallback onChange;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(15, 14, 14, 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  address.fullName,
                  key: const Key('checkoutAddressName'),
                  style: TextHelper.heading2.copyWith(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              TextButton(
                key: const Key('changeAddressButton'),
                onPressed: onChange,
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: const Size(48, 28),
                  foregroundColor: AppColors.secondary,
                ),
                child: Text(
                  'Change',
                  style: TextHelper.textbutton.copyWith(
                    fontSize: 12,
                    color: AppColors.secondary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            address.formattedAddress,
            key: const Key('checkoutAddressText'),
            style: TextHelper.textbutton.copyWith(fontSize: 12, height: 1.4),
          ),
          const SizedBox(height: 5),
          Text(
            address.phoneNumber,
            key: const Key('checkoutAddressPhone'),
            style: TextHelper.textbutton.copyWith(
              fontSize: 11,
              color: AppColors.textsecondary,
            ),
          ),
        ],
      ),
    );
  }
}
