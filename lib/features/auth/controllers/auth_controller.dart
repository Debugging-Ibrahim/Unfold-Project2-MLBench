import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/repositories/authentication_repository.dart';
import '../../../data/repositories/user_repository.dart';
import '../../../navigation_menu.dart';
import '../../../utils/constants/image_strings.dart';
import '../../../utils/popups/snackbars.dart';
import 'user_controller.dart';

/// AuthController: Manages authentication screen states and Firebase Auth flows.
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

  /// Sign In with Email & Password
  Future<void> signInWithEmail() async {
    try {
      final email = emailController.text.trim();
      final password = passwordController.text.trim();

      if (email.isEmpty || password.isEmpty) {
        USnackbars.showError(
          title: 'Missing Fields',
          message: 'Please enter both email and password.',
        );
        return;
      }

      isLoading.value = true;

      // 1. Firebase Auth Sign-In
      final userCredential = await UAuthenticationRepository.instance.loginWithEmailAndPassword(email, password);
      final uid = userCredential.user?.uid;

      if (uid != null) {
        // 2. Fetch User Record from Firestore
        final userModel = await UUserRepository.instance.fetchUserDetails(uid);
        if (userModel != null) {
          UserController.instance.updateUserProfile(userModel);
        }
      }

      isLoading.value = false;

      USnackbars.showSuccess(
        title: 'Welcome Back! 👋',
        message: 'Signed in successfully.',
      );

      Get.offAll(() => const NavigationMenu());
    } catch (e) {
      isLoading.value = false;
      USnackbars.showError(
        title: 'Sign In Error',
        message: e.toString(),
      );
    }
  }

  /// Sign In with Google
  Future<void> signInWithGoogle() async {
    try {
      isLoading.value = true;
      final userCredential = await UAuthenticationRepository.instance.signInWithGoogle();

      if (userCredential == null) {
        isLoading.value = false;
        return; // User cancelled
      }

      final user = userCredential.user;
      if (user != null) {
        // Check if user record exists in Firestore, else create default record
        var userModel = await UUserRepository.instance.fetchUserDetails(user.uid);
        if (userModel == null) {
          final names = (user.displayName ?? 'User').split(' ');
          userModel = UUserModel(
            id: user.uid,
            username: (user.email ?? 'user').split('@')[0],
            firstName: names.isNotEmpty ? names[0] : 'User',
            lastName: names.length > 1 ? names.sublist(1).join(' ') : '',
            gender: 'Not Specified',
            dob: '01/01/2000',
            address: '',
            bio: 'Unfold visual explorer ✨',
            profilePicUrl: user.photoURL ?? UImages.onBoardingOrbitHub,
            interests: ['Photography', 'Design'],
            createdAt: DateTime.now().toIso8601String(),
          );
          await UUserRepository.instance.saveUserRecord(userModel);
        }

        UserController.instance.updateUserProfile(userModel);
      }

      isLoading.value = false;

      USnackbars.showSuccess(
        title: 'Welcome to Unfold! 🎉',
        message: 'Signed in with Google.',
      );

      Get.offAll(() => const NavigationMenu());
    } catch (e) {
      isLoading.value = false;
      USnackbars.showError(
        title: 'Google Sign-In Error',
        message: e.toString(),
      );
    }
  }

  /// Send Password Reset Email
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      if (email.trim().isEmpty) {
        USnackbars.showError(
          title: 'Email Required',
          message: 'Please enter your account email address.',
        );
        return;
      }
      await UAuthenticationRepository.instance.sendPasswordResetEmail(email.trim());
      USnackbars.showSuccess(
        title: 'Reset Email Sent 📩',
        message: 'Check your inbox for password reset instructions.',
      );
    } catch (e) {
      USnackbars.showError(
        title: 'Reset Error',
        message: e.toString(),
      );
    }
  }
}
