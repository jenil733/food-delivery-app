import 'dart:async';

import 'package:delivery/src/core/utils/navigation/app_routes.dart';
import 'package:delivery/src/core/utils/helper/app_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OtpController extends GetxController {
  static const int otpLength = 4;

  final List<TextEditingController> digitControllers = List.generate(
    otpLength,
    (_) => TextEditingController(),
  );
  final List<FocusNode> focusNodes = List.generate(
    otpLength,
    (_) => FocusNode(),
  );
  final RxInt resendSeconds = 30.obs;
  final RxList<bool> filledDigits = List<bool>.filled(otpLength, false).obs;

  late final String phoneNumber;
  Timer? _resendTimer;

  String get formattedPhoneNumber => '+91 $phoneNumber';

  void editPhoneNumber() => Get.back<void>();

  @override
  void onInit() {
    super.onInit();
    phoneNumber = (Get.arguments as String?) ?? '';
    _startResendTimer();
  }

  void onDigitChanged(int index, String value) {
    filledDigits[index] = value.isNotEmpty;
    if (value.isNotEmpty && index < otpLength - 1) {
      focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      focusNodes[index - 1].requestFocus();
    }
  }

  void verifyOtp() {
    final otp = digitControllers.map((controller) => controller.text).join();
    if (otp.length != otpLength) {
      AppToast.error(
        'Invalid OTP',
        'Please enter the complete $otpLength-digit OTP.',
      );
      return;
    }
    Get.offNamed<void>(AppRoutes.otpSuccess);
  }

  void resendOtp() {
    if (resendSeconds.value > 0) return;
    for (final controller in digitControllers) {
      controller.clear();
    }
    filledDigits.fillRange(0, otpLength, false);
    focusNodes.first.requestFocus();
    resendSeconds.value = 30;
    _startResendTimer();
  }

  void _startResendTimer() {
    _resendTimer?.cancel();
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (resendSeconds.value == 0) {
        timer.cancel();
      } else {
        resendSeconds.value--;
      }
    });
  }

  @override
  void onClose() {
    _resendTimer?.cancel();
    for (final controller in digitControllers) {
      controller.dispose();
    }
    for (final focusNode in focusNodes) {
      focusNode.dispose();
    }
    super.onClose();
  }
}
