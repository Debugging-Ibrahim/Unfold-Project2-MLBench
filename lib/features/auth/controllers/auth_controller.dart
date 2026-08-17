import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../navigation_menu.dart';

/// AuthController: Manages authentication screen states.
/// Frontend preview mode: All validation & backend restrictions are bypassed.
class AuthController extends GetxController {
  static AuthController get instance => Get.find();

  // Form Controllers
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  // Reactive State
  final RxBool isLoading = false.obs;
  final RxBool isPasswordVisible = false.obs;
  final RxnString errorMessage = RxnString(null);

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  /// Sign In with Email & Password (Direct Navigation)
  Future<void> signInWithEmail() async {
    Get.offAll(() => const NavigationMenu());
  }

  /// Sign In with Google (Direct Navigation)
  Future<void> signInWithGoogle() async {
    Get.offAll(() => const NavigationMenu());
  }
}
