import 'package:delivery/src/core/utils/navigation/app_routes.dart';
import 'package:delivery/src/core/utils/helper/app_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignUpController extends GetxController {
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();

  void signUp() {
    final name = nameController.text.trim();
    final phone = phoneController.text.trim();
    final email = emailController.text.trim();

    if (name.isEmpty) {
      _showError('Invalid name', 'Please enter your name.');
      return;
    }
    if (phone.length != 10) {
      _showError(
        'Invalid phone number',
        'Please enter a valid 10-digit phone number.',
      );
      return;
    }
    if (!GetUtils.isEmail(email)) {
      _showError('Invalid email', 'Please enter a valid email address.');
      return;
    }

    Get.toNamed(AppRoutes.otp, arguments: phone);
  }

  void openLogin() => Get.offNamed<void>(AppRoutes.login);

  void _showError(String title, String message) {
    AppToast.error(title, message);
  }

  @override
  void onClose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    super.onClose();
  }
}
