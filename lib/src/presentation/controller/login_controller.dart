import 'package:delivery/src/core/utils/navigation/app_routes.dart';
import 'package:delivery/src/core/utils/helper/app_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  final TextEditingController phoneController = TextEditingController();

  void continueLogin() {
    final phoneNumber = phoneController.text.trim();
    if (phoneNumber.length != 10) {
      AppToast.error(
        'Invalid phone number',
        'Please enter a valid 10-digit phone number.',
      );
      return;
    }
    Get.toNamed(AppRoutes.otp, arguments: phoneNumber);
  }

  @override
  void onClose() {
    phoneController.dispose();
    super.onClose();
  }
}
