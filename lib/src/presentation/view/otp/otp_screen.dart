import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/constant/app_image.dart';
import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:delivery/src/core/widgets/global_button.dart';
import 'package:delivery/src/presentation/controller/otp_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class OtpScreen extends GetView<OtpController> {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: AppColors.background,
      ),
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) => SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Column(
                    children: [
                      const SizedBox(height: 64),
                      Text(
                        'OTP Verification',
                        textAlign: TextAlign.center,
                        style: TextHelper.heading3,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Enter the code from the sms we sent',
                        textAlign: TextAlign.center,
                        style: TextHelper.head,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            controller.formattedPhoneNumber,
                            style: TextHelper.textbutton2.copyWith(
                              color: Colors.green,
                            ),
                          ),
                          const SizedBox(width: 4),
                          IconButton(
                            key: const Key('editOtpPhoneButton'),
                            onPressed: controller.editPhoneNumber,
                            visualDensity: VisualDensity.compact,
                            icon: SvgPicture.asset(
                              vector,
                              width: 18,
                              height: 18,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 28),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 320),
                        child: Obx(
                          () => Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: List.generate(
                              OtpController.otpLength,
                              (index) => SizedBox(
                                width: 56,
                                height: 56,
                                child: TextField(
                                  key: Key('otpDigit$index'),
                                  controller:
                                      controller.digitControllers[index],
                                  focusNode: controller.focusNodes[index],
                                  autofocus: index == 0,
                                  keyboardType: TextInputType.number,
                                  textAlign: TextAlign.center,
                                  maxLength: 1,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly,
                                  ],
                                  onChanged: (value) =>
                                      controller.onDigitChanged(index, value),
                                  style: TextHelper.heading1.copyWith(
                                    color: controller.filledDigits[index]
                                        ? AppColors.background
                                        : AppColors.textPrimary,
                                  ),
                                  decoration: InputDecoration(
                                    counterText: '',
                                    filled: true,
                                    fillColor: controller.filledDigits[index]
                                        ? AppColors.secondary
                                        : AppColors.primary.withValues(
                                            alpha: 0.07,
                                          ),
                                    contentPadding: EdgeInsets.zero,
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(9),
                                      borderSide: BorderSide.none,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 320),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Obx(
                              () => controller.resendSeconds.value == 0
                                  ? TextButton(
                                      onPressed: controller.resendOtp,
                                      child: Text(
                                        'Resend OTP',
                                        style: TextHelper.textbutton.copyWith(
                                          color: AppColors.secondary,
                                        ),
                                      ),
                                    )
                                  : Text(
                                      'Resend OTP',
                                      style: TextHelper.textbutton.copyWith(
                                        color: AppColors.secondary,
                                      ),
                                    ),
                            ),
                            Obx(
                              () => Text(
                                '00:${controller.resendSeconds.value.toString().padLeft(2, '0')}',
                                style: TextHelper.textbutton.copyWith(
                                  color: AppColors.primary,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 440),
                        child: GlobalButton(
                          label: 'Continue',
                          height: 48,
                          textStyle: TextHelper.button2,
                          onPressed: controller.verifyOtp,
                        ),
                      ),
                      const SizedBox(height: 28),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
