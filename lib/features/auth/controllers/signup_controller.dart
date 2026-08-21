import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../data/repositories/authentication_repository.dart';
import '../../../data/repositories/user_repository.dart';
import '../../../navigation_menu.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/image_strings.dart';
import '../../../utils/popups/snackbars.dart';
import 'user_controller.dart';

/// SignupController: Manages state & backend integration across Signup Step 1 (Profile) & Step 2 (Interests).
class SignupController extends GetxController {
  static SignupController get instance => Get.find();

  // Step 1 Form Controllers
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final usernameController = TextEditingController();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final addressController = TextEditingController();
  final bioController = TextEditingController();

  // Step 1 Reactive State
  final Rx<DateTime?> dateOfBirth = Rx<DateTime?>(null);
  final RxString selectedGender = 'Male'.obs;
  final RxnString profileImagePath = RxnString(null);
  final RxBool isPasswordVisible = false.obs;
  final RxBool isCheckingUsername = false.obs;
  final RxBool isUsernameAvailable = true.obs;

  // Step 2 Reactive State
  final RxList<String> selectedInterests = <String>[].obs;

  // General State
  final RxBool isLoading = false.obs;

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    usernameController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    addressController.dispose();
    bioController.dispose();
    super.onClose();
  }

  void setGender(String gender) {
    selectedGender.value = gender;
  }

  /// Check username availability against Firestore
  Future<bool> validateUsernameUniqueness() async {
    final rawUsername = usernameController.text.trim();
    if (rawUsername.isEmpty) return true;

    isCheckingUsername.value = true;
    final exists = await UUserRepository.instance.checkUsernameExists(rawUsername);
    isCheckingUsername.value = false;

    isUsernameAvailable.value = !exists;
    if (exists) {
      USnackbars.showError(
        title: 'Username Unavailable',
        message: 'The username "@$rawUsername" is already taken. Please pick another one.',
      );
    }
    return !exists;
  }

  /// Date Picker for Date of Birth
  Future<void> pickDateOfBirth(BuildContext context) async {
    final now = DateTime.now();
    final initialDate = dateOfBirth.value ?? DateTime(2002, 1, 1);
    final firstDate = DateTime(1920);
    final lastDate = DateTime(now.year - 13);

    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: UColors.brightSun,
              onPrimary: UColors.background,
              surface: UColors.surface,
              onSurface: UColors.softWhite,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      dateOfBirth.value = picked;
    }
  }

  String get formattedDateOfBirth {
    if (dateOfBirth.value == null) return '01-Jan-2002';
    return DateFormat('dd-MMM-yyyy').format(dateOfBirth.value!);
  }

  /// Toggle Interest selection
  void toggleInterest(String interestId) {
    if (selectedInterests.contains(interestId)) {
      selectedInterests.remove(interestId);
    } else {
      if (selectedInterests.length < 5) {
        selectedInterests.add(interestId);
      } else {
        USnackbars.showInfo(
          title: 'Maximum Reached',
          message: 'You can select up to 5 interests.',
        );
      }
    }
  }

  /// Complete Signup action: Registers in Firebase Auth & creates Firestore user document
  Future<void> completeSignup() async {
    try {
      isLoading.value = true;

      // 1. Form Validation
      if (emailController.text.trim().isEmpty || passwordController.text.trim().isEmpty) {
        USnackbars.showError(title: 'Required Fields', message: 'Email and password cannot be empty.');
        isLoading.value = false;
        return;
      }

      // 2. Validate Username Uniqueness in Firestore
      final isUnique = await validateUsernameUniqueness();
      if (!isUnique) {
        isLoading.value = false;
        return;
      }

      // 3. Firebase Auth Registration
      final userCredential = await UAuthenticationRepository.instance.registerWithEmailAndPassword(
        emailController.text.trim(),
        passwordController.text.trim(),
      );

      final uid = userCredential.user?.uid ?? DateTime.now().millisecondsSinceEpoch.toString();

      // 4. Construct UserModel
      final userModel = UUserModel(
        id: uid,
        username: usernameController.text.trim().isEmpty ? 'user_$uid' : usernameController.text.trim(),
        firstName: firstNameController.text.trim().isEmpty ? 'Mira' : firstNameController.text.trim(),
        lastName: lastNameController.text.trim().isEmpty ? 'Davis' : lastNameController.text.trim(),
        gender: selectedGender.value,
        dob: formattedDateOfBirth,
        address: addressController.text.trim(),
        bio: bioController.text.trim().isEmpty ? 'Visual Storyteller ✨' : bioController.text.trim(),
        profilePicUrl: profileImagePath.value ?? UImages.onBoardingOrbitHub,
        interests: selectedInterests.isEmpty ? ['Photography', 'Design'] : selectedInterests.toList(),
        createdAt: DateTime.now().toIso8601String(),
      );

      // 5. Save Firestore Record
      await UUserRepository.instance.saveUserRecord(userModel);

      // 6. Update Local User Controller State
      UserController.instance.updateUserProfile(userModel);

      isLoading.value = false;

      USnackbars.showSuccess(
        title: 'Account Created! 🎉',
        message: 'Welcome to Unfold, @${userModel.username}!',
      );

      Get.offAll(() => const NavigationMenu());
    } catch (e) {
      isLoading.value = false;
      USnackbars.showError(
        title: 'Signup Failed',
        message: e.toString(),
      );
    }
  }
}
