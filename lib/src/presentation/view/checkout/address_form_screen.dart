import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:delivery/src/core/widgets/common_app_bar.dart';
import 'package:delivery/src/presentation/model/delivery_address.dart';
import 'package:flutter/material.dart';

class AddressFormScreen extends StatefulWidget {
  const AddressFormScreen({super.key, this.initialAddress});

  final DeliveryAddress? initialAddress;

  @override
  State<AddressFormScreen> createState() => _AddressFormScreenState();
}

class _AddressFormScreenState extends State<AddressFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _fullNameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _pincodeController;
  late final TextEditingController _addressController;
  late final TextEditingController _landmarkController;
  late final TextEditingController _cityController;
  late final TextEditingController _stateController;

  bool get _isEditing => widget.initialAddress != null;

  @override
  void initState() {
    super.initState();
    final address = widget.initialAddress;
    _fullNameController = TextEditingController(text: address?.fullName);
    _phoneController = TextEditingController(text: address?.phoneNumber);
    _pincodeController = TextEditingController(text: address?.pincode);
    _addressController = TextEditingController(text: address?.address);
    _landmarkController = TextEditingController(text: address?.landmark);
    _cityController = TextEditingController(text: address?.city);
    _stateController = TextEditingController(text: address?.state);
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _phoneController.dispose();
    _pincodeController.dispose();
    _addressController.dispose();
    _landmarkController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    super.dispose();
  }

  String? _required(String? value) {
    if (value == null || value.trim().isEmpty) return 'This field is required';
    return null;
  }

  void _saveAddress() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    Navigator.of(context).pop(
      DeliveryAddress(
        fullName: _fullNameController.text.trim(),
        phoneNumber: _phoneController.text.trim(),
        pincode: _pincodeController.text.trim(),
        address: _addressController.text.trim(),
        landmark: _landmarkController.text.trim(),
        city: _cityController.text.trim(),
        state: _stateController.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CommonAppBar(
        title: _isEditing ? 'Change Address' : 'Add Address',
        onBack: () => Navigator.of(context).pop(),
      ),
      body: SafeArea(
        top: false,
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
            children: [
              _AddressField(
                label: 'Full Name',
                controller: _fullNameController,
                validator: _required,
                textInputAction: TextInputAction.next,
              ),
              _AddressField(
                label: 'Phone number',
                controller: _phoneController,
                validator: (value) {
                  final requiredError = _required(value);
                  if (requiredError != null) return requiredError;
                  if (!RegExp(r'^\d{10}$').hasMatch(value!.trim())) {
                    return 'Enter a valid 10 digit phone number';
                  }
                  return null;
                },
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.next,
              ),
              _AddressField(
                label: 'Pincode',
                controller: _pincodeController,
                validator: (value) {
                  final requiredError = _required(value);
                  if (requiredError != null) return requiredError;
                  if (!RegExp(r'^\d{6}$').hasMatch(value!.trim())) {
                    return 'Enter a valid 6 digit pincode';
                  }
                  return null;
                },
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
              ),
              _AddressField(
                label: 'Address',
                controller: _addressController,
                validator: _required,
                maxLines: 3,
                textInputAction: TextInputAction.newline,
              ),
              _AddressField(
                label: 'Landmarks (Optional)',
                controller: _landmarkController,
                textInputAction: TextInputAction.next,
              ),
              _AddressField(
                label: 'City',
                controller: _cityController,
                validator: _required,
                textInputAction: TextInputAction.next,
              ),
              _AddressField(
                label: 'State',
                controller: _stateController,
                validator: _required,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _saveAddress(),
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 46,
                child: FilledButton(
                  key: const Key('saveAddressButton'),
                  onPressed: _saveAddress,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.secondary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  child: Text(
                    _isEditing ? 'Update Address' : 'Save Address',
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

class _AddressField extends StatelessWidget {
  const _AddressField({
    required this.label,
    required this.controller,
    this.validator,
    this.keyboardType,
    this.textInputAction,
    this.maxLines = 1,
    this.onSubmitted,
  });

  final String label;
  final TextEditingController controller;
  final FormFieldValidator<String>? validator;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final int maxLines;
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextHelper.textbutton.copyWith(fontSize: 12,fontWeight: FontWeight.w400)),
          const SizedBox(height: 7),
          TextFormField(
            key: Key('addressField_$label'),
            controller: controller,
            validator: validator,
            keyboardType: keyboardType,
            textInputAction: textInputAction,
            maxLines: maxLines,
            onFieldSubmitted: onSubmitted,
            style: TextHelper.heading2.copyWith(fontSize: 13),
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 12,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: BorderSide(
                  color: Colors.black.withValues(alpha: .08),
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: BorderSide(
                  color: Colors.black.withValues(alpha: .08),
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: const BorderSide(color: AppColors.secondary),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
