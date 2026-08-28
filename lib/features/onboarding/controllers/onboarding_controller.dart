import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../auth/screens/sign_in_screen.dart';

class OnboardingController extends GetxController {
  static OnboardingController get instance => Get.find();

  final pageController = PageController();
  final currentPage = 0.obs;

  void updatePageIndicator(int index) {
    currentPage.value = index;
  }

  void nextPage() {
    if (currentPage.value < 1) {
      final nextIndex = currentPage.value + 1;
      pageController.animateToPage(
        nextIndex,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    } else {
      // Completed onboarding -> proceed to Sign In screen
      Get.offAll(() => const USignInScreen());
    }
  }

  void skipPage() {
    Get.offAll(() => const USignInScreen());
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
