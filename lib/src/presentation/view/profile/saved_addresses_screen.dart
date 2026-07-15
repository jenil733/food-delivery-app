import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:delivery/src/core/widgets/common_app_bar.dart';
import 'package:delivery/src/presentation/model/delivery_address.dart';
import 'package:delivery/src/presentation/view/checkout/address_form_screen.dart';
import 'package:flutter/material.dart';

class SavedAddressesScreen extends StatefulWidget {
  const SavedAddressesScreen({super.key});

  @override
  State<SavedAddressesScreen> createState() => _SavedAddressesScreenState();
}

class _SavedAddressesScreenState extends State<SavedAddressesScreen> {
  final List<DeliveryAddress> _addresses = [
    const DeliveryAddress(
      fullName: 'Lunara',
      phoneNumber: '9876543210',
      pincode: '624001',
      address: '123, Bharathi street',
      city: 'Chennai',
      state: 'Tamil Nadu',
    ),
  ];

  Future<void> _addAddress() async {
    final address = await Navigator.of(context).push<DeliveryAddress>(
      MaterialPageRoute(builder: (_) => const AddressFormScreen()),
    );
    if (address != null && mounted) {
      setState(() => _addresses.add(address));
    }
  }

  Future<void> _editAddress(int index) async {
    final address = await Navigator.of(context).push<DeliveryAddress>(
      MaterialPageRoute(
        builder: (_) => AddressFormScreen(initialAddress: _addresses[index]),
      ),
    );
    if (address != null && mounted) {
      setState(() => _addresses[index] = address);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CommonAppBar(
        title: 'Addresses',
        onBack: () => Navigator.of(context).pop(),
      ),
      body: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Saved Addresses',
                      style: TextHelper.heading2.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  FilledButton.icon(
                    key: const Key('addProfileAddressButton'),
                    onPressed: _addAddress,
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.secondary,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(0, 38),
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    icon: const Icon(Icons.add_rounded, size: 18),
                    label: Text(
                      'Add Address',
                      style: TextHelper.textbutton.copyWith(
                        color: Colors.white,
                        fontSize: 11,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Expanded(
                child: ListView.separated(
                  key: const Key('savedAddressesList'),
                  itemCount: _addresses.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 14),
                  itemBuilder: (context, index) => _SavedAddressCard(
                    key: Key('savedAddressCard_$index'),
                    address: _addresses[index],
                    onEdit: () => _editAddress(index),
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

class _SavedAddressCard extends StatelessWidget {
  const _SavedAddressCard({
    required this.address,
    required this.onEdit,
    super.key,
  });

  final DeliveryAddress address;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(color: AppColors.secondary.withValues(alpha: .2)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .04),
            blurRadius: 7,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.secondary.withValues(alpha: .12),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.location_on_outlined,
              size: 20,
              color: AppColors.secondary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  address.fullName,
                  style: TextHelper.heading2.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  address.formattedAddress,
                  style: TextHelper.textbutton.copyWith(
                    fontSize: 11,
                    height: 1.45,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  address.phoneNumber,
                  style: TextHelper.textbutton.copyWith(
                    fontSize: 10,
                    color: AppColors.textsecondary,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Edit address',
            onPressed: onEdit,
            visualDensity: VisualDensity.compact,
            icon: const Icon(
              Icons.edit_outlined,
              size: 19,
              color: AppColors.secondary,
            ),
          ),
        ],
      ),
    );
  }
}
