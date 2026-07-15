import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppToast {
  const AppToast._();

  static void success(String title, String message) {
    _show(title: title, message: message, isSuccess: true);
  }

  static void error(String title, String message) {
    _show(title: title, message: message, isSuccess: false);
  }

  static void _show({
    required String title,
    required String message,
    required bool isSuccess,
  }) {
    if (Get.isSnackbarOpen) Get.closeCurrentSnackbar();

    final accent = isSuccess ? AppColors.success : AppColors.primary;
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.TOP,
      margin: const EdgeInsets.fromLTRB(14, 12, 14, 0),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      maxWidth: 440,
      borderRadius: 9,
      borderWidth: 1,
      borderColor: accent.withValues(alpha: .28),
      backgroundColor: Colors.white,
      colorText: AppColors.textPrimary,
      boxShadows: [
        BoxShadow(
          color: Colors.black.withValues(alpha: .12),
          blurRadius: 12,
          offset: const Offset(0, 4),
        ),
      ],
      icon: Icon(
        isSuccess ? Icons.check_circle_rounded : Icons.error_rounded,
        color: accent,
        size: 24,
      ),
      shouldIconPulse: false,
      titleText: Text(
        title,
        style: TextHelper.heading2.copyWith(
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
      ),
      messageText: Text(
        message,
        style: TextHelper.textbutton.copyWith(
          fontSize: 11,
          fontWeight: FontWeight.w400,
          color: AppColors.textsecondary,
        ),
      ),
      duration: const Duration(seconds: 2),
      animationDuration: const Duration(milliseconds: 280),
      isDismissible: true,
      dismissDirection: DismissDirection.up,
    );
  }
}
