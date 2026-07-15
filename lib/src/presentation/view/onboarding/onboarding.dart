import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/constant/app_image.dart';
import 'package:delivery/src/core/widgets/global_button.dart';
import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:delivery/src/presentation/controller/onboarding_controller.dart';
import 'package:delivery/src/presentation/view/splash/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class OnboardingScreen extends GetView<OnboardingController> {
  const OnboardingScreen({super.key});

  static const _pages = [
    _OnboardingData(
      image: onboarding1,
      title: 'Delicious food Anytime',
      description:
          'Order from a wide variety of meals and satisfy your cravings instantly.',
    ),
    _OnboardingData(
      image: onboarding2,
      title: 'Order Anytime, Anywhere',
      description:
          'Craving your favorite meal? Order delicious food anytime, anywhere with just a few taps.',
    ),
    _OnboardingData(
      image: onboarding3,
      title: 'Fast Delivery',
      description:
          'We make fast, simple and free no matter if you order online or cash.',
    ),
  ];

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
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: controller.skip,
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.fromLTRB(20, 10, 18, 6),
                    textStyle: TextHelper.textbutton,
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Skip'),
                      SizedBox(width: 2),
                      Icon(Icons.chevron_right_rounded, size: 20),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: PageView.builder(
                  controller: controller.pageController,
                  onPageChanged: controller.onPageChanged,
                  itemCount: _pages.length,
                  physics: const BouncingScrollPhysics(),
                  itemBuilder: (context, index) =>
                      _OnboardingPage(data: _pages[index], index: index),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 28),
                child: Obx(
                  () => GlobalButton(
                    label: controller.isLastPage ? 'Get Started' : 'Next',
                    onPressed: controller.nextPage,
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

class _OnboardingPage extends StatelessWidget {
  const _OnboardingPage({required this.data, required this.index});

  final _OnboardingData data;
  final int index;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final height = size.height;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: height * 0.035),
          Center(
            child: Transform.translate(
              offset: Offset(index == 2 ? -size.width * 0.15 : 0, 0),
              child: SizedBox(
                height: height.clamp(620, 900) * 0.34,
                child: EmbeddedSvgAsset(data.image, fit: BoxFit.contain),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(3, (dot) {
              final selected = dot == index;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                width: selected ? 16 : 7,
                height: 4,
                margin: const EdgeInsets.symmetric(horizontal: 2),
                decoration: BoxDecoration(
                  color: selected
                      ? AppColors.secondary
                      : const Color(0xFFF08B82),
                  borderRadius: BorderRadius.circular(4),
                ),
              );
            }),
          ),
          SizedBox(height: height * 0.045),
          Text(data.title, style: TextHelper.heading1),
          const SizedBox(height: 14),
          Text(data.description, style: TextHelper.heading2),
        ],
      ),
    );
  }
}

class _OnboardingData {
  const _OnboardingData({
    required this.image,
    required this.title,
    required this.description,
  });

  final String image;
  final String title;
  final String description;
}
