import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../navigation_menu.dart';
import '../../../utils/constants/colors.dart';

/// SignupController: Shared GetX controller managing state across
/// Signup Step 1 (Profile Details) and Signup Step 2 (Interests).
/// Frontend preview mode: All validation & backend restrictions are bypassed.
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

  // Step 2 Reactive State
  final RxList<String> selectedInterests = <String>[].obs;

  // General State
  final RxBool isLoading = false.obs;
  final RxnString errorMessage = RxnString(null);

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

  /// Toggle Interest selection (Unrestricted in preview mode)
  void toggleInterest(String interestId) {
    if (selectedInterests.contains(interestId)) {
      selectedInterests.remove(interestId);
    } else {
      selectedInterests.add(interestId);
    }
  }

  /// Complete Signup action on Step 2 (Direct navigation, zero blocking)
  Future<void> completeSignup() async {
    Get.offAll(() => const NavigationMenu());
  }
}
