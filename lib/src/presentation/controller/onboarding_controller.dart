import 'package:delivery/src/core/utils/navigation/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnboardingController extends GetxController {
  final PageController pageController = PageController();
  final RxInt currentPage = 0.obs;

  bool get isLastPage => currentPage.value == 2;

  void onPageChanged(int page) => currentPage.value = page;

  Future<void> nextPage() async {
    if (isLastPage) {
      await Get.offNamed<void>(AppRoutes.login);
      return;
    }
    await pageController.nextPage(
      duration: const Duration(milliseconds: 420),
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> skip() async {
    await pageController.animateToPage(
      2,
      duration: const Duration(milliseconds: 520),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
