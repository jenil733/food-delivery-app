import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:delivery/src/core/widgets/global_button.dart';
import 'package:delivery/src/presentation/controller/sign_up_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class SignUpScreen extends GetView<SignUpController> {
  const SignUpScreen({super.key});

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
                      const SizedBox(height: 52),
                      Text(
                        'Sign Up',
                        textAlign: TextAlign.center,
                        style: TextHelper.heading3 ,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Create an account to continue',
                        textAlign: TextAlign.center,
                        style: TextHelper.heading2,
                      ),
                      const SizedBox(height: 38),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 440),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _SignUpField(
                              key: const Key('signUpNameField'),
                              label: 'Name',
                              hintText: 'Enter your Name',
                              controller: controller.nameController,
                              textCapitalization: TextCapitalization.words,
                              prefixIcon: Icons.person_outline_rounded,
                            ),
                            const SizedBox(height: 18),
                            _SignUpField(
                              key: const Key('signUpPhoneField'),
                              label: 'Phone number',
                              hintText: 'Enter your Phone Number',
                              controller: controller.phoneController,
                              keyboardType: TextInputType.phone,
                              maxLength: 10,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                              ],
                              prefixIcon: Icons.phone_outlined,
                            ),
                            const SizedBox(height: 18),
                            _SignUpField(
                              key: const Key('signUpEmailField'),
                              label: 'Email Address',
                              hintText: 'Enter your Email',
                              controller: controller.emailController,
                              keyboardType: TextInputType.emailAddress,
                              prefixIcon: Icons.mail_outline_rounded,
                            ),
                            const SizedBox(height: 28),
                            GlobalButton(
                              label: 'Sign Up',
                              height: 48,
                              textStyle: TextHelper.button2,
                              onPressed: controller.signUp,
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Already have an account?',
                            style: TextHelper.textbutton.copyWith(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          TextButton(
                            key: const Key('signUpLoginButton'),
                            onPressed: controller.openLogin,
                            style: TextButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                              ),
                              minimumSize: const Size(0, 32),
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            child: Text(
                              'Login',
                              style: TextHelper.textbutton.copyWith(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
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

class _SignUpField extends StatelessWidget {
  const _SignUpField({
    required this.label,
    required this.hintText,
    required this.controller,
    required this.prefixIcon,
    super.key,
    this.keyboardType,
    this.textCapitalization = TextCapitalization.none,
    this.maxLength,
    this.inputFormatters,
  });

  final String label;
  final String hintText;
  final TextEditingController controller;
  final IconData prefixIcon;
  final TextInputType? keyboardType;
  final TextCapitalization textCapitalization;
  final int? maxLength;
  final List<TextInputFormatter>? inputFormatters;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextHelper.textbutton),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          textCapitalization: textCapitalization,
          maxLength: maxLength,
          inputFormatters: inputFormatters,
          style: TextHelper.heading2,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: TextHelper.head,
            prefixIcon: Icon(prefixIcon, size: 19, color: AppColors.secondary),
            filled: true,
            fillColor: AppColors.primary.withValues(alpha: 0.07),
            counterText: '',
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 15,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(9),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }
}
