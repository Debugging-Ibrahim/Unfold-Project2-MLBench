import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:image_picker/image_picker.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/image_strings.dart';
import '../../../utils/constants/text_strings.dart';
import '../../../utils/theme/custom/text_theme.dart';
import '../controllers/signup_controller.dart';
import '../widgets/auth_text_field.dart';
import '../widgets/dob_timeline_picker.dart';
import '../widgets/inverted_wave_panel_background.dart';
import 'sign_in_screen.dart';
import 'signup_interests_screen.dart';

/// USignupProfileScreen: Signup Step 1 of 2 (Profile Details) with clean, spacious layout.
class USignupProfileScreen extends StatelessWidget {
  const USignupProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SignupController());
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: UColors.background, // Big Stone #141D38
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Stack(
          children: [
            // 1. Inverted Two-Tone Wave Background (Bright Sun Top / Big Stone Bottom)
            const Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: 290.0,
              child: UInvertedWavePanelBackground(upperHeightRatio: 1.0),
            ),

            // 2. Main Content Layout (Entire Screen Scrollable)
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 8.0),

                    // ── Top Header Bar (UnFold Logo Mark & "Sign In" Link) ──
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // App Logo Mark inside rounded dark square
                        Container(
                          width: 44.0,
                          height: 44.0,
                          decoration: BoxDecoration(
                            color: UColors.background, // Big Stone #141D38
                            borderRadius: BorderRadius.circular(14.0),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.25),
                                blurRadius: 10.0,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(14.0),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Image.asset(
                                UImages.appLogo,
                                fit: BoxFit.contain,
                                errorBuilder: (context, error, stackTrace) {
                                  return const Icon(
                                    Iconsax.home_15,
                                    color: UColors.brightSun,
                                    size: 22,
                                  );
                                },
                              ),
                            ),
                          ),
                        ),

                        // "Sign In" Text Link Button (Caveat Script Font)
                        TextButton(
                          onPressed: () => Get.off(() => const USignInScreen()),
                          style: TextButton.styleFrom(
                            foregroundColor: UColors.background,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 4),
                          ),
                          child: Text(
                            UTexts.signIn,
                            style: textTheme.scriptAccent.copyWith(color: UColors.background),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12.0),

                    // ── Upper Panel Row: "Let's get you UnFolding" Headline & Profile Photo Affordance ──
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Left Column: Prominent Headline
                        Expanded(
                          child: Padding(
                            padding:
                                const EdgeInsets.only(top: 4.0, bottom: 4.0),
                            child: RichText(
                              text: TextSpan(
                                style: textTheme.displayMedium?.copyWith(
                                  fontFamily: 'Hogiva',
                                  fontSize: 34.0,
                                  color: UColors.background,
                                  height: 1.30,
                                  letterSpacing: 0.5,
                                ) ?? const TextStyle(
                                  fontFamily: 'Hogiva',
                                  fontSize: 34.0,
                                  color:
                                      UColors.background, // Big Stone #141D38
                                  height: 1.30,
                                  letterSpacing: 0.5,
                                ),
                                children: const [
                                  TextSpan(text: "Let's get you\n"),
                                  TextSpan(
                                    text: 'UnFolding',
                                    style: TextStyle(
                                      fontFamily: 'Caveat',
                                      fontSize: 40.0,
                                      fontWeight: FontWeight.w700,
                                      fontStyle: FontStyle.italic,
                                      color: UColors.background,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 12.0),

                        // Right Column: Circular Profile Photo Upload with live preview
                        Column(
                          children: [
                            GestureDetector(
                              onTap: () async {
                                final picker = ImagePicker();
                                final picked = await picker.pickImage(
                                  source: ImageSource.gallery,
                                  imageQuality: 85,
                                );
                                if (picked != null) {
                                  controller.profileImagePath.value = picked.path;
                                }
                              },
                              child: Obx(() {
                                final path = controller.profileImagePath.value;
                                return Container(
                                  width: 64.0,
                                  height: 64.0,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: UColors.background,
                                    border: Border.all(
                                      color: path != null
                                          ? UColors.brightSun
                                          : UColors.background.withValues(alpha: 0.5),
                                      width: 2.5,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(alpha: 0.3),
                                        blurRadius: 10.0,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  child: ClipOval(
                                    child: path != null
                                        ? Image.file(
                                            File(path),
                                            fit: BoxFit.cover,
                                          )
                                        : const Icon(
                                            Iconsax.user_add,
                                            color: UColors.brightSun,
                                            size: 28.0,
                                          ),
                                  ),
                                );
                              }),
                            ),
                            const SizedBox(height: 4.0),
                            const SizedBox(
                              width: 100.0,
                              child: Text(
                                '(optional)',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontFamily: 'Manrope',
                                  fontSize: 11.0,
                                  fontWeight: FontWeight.w600,
                                  color: UColors.background,
                                  height: 1.2,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 64.0),

                    // ── Lower Form Fields (Spacious, Un-cluttered Layout) ──

                    // 1. Email Field
                    UAuthTextField(
                      label: UTexts.email,
                      hintText: 'you@example.com',
                      controller: controller.emailController,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                    ),

                    const SizedBox(height: 20.0),

                    // 2. Password Field
                    Obx(
                      () => UAuthTextField(
                        label: UTexts.password,
                        hintText: '••••••••',
                        controller: controller.passwordController,
                        isPassword: true,
                        isObscured: !controller.isPasswordVisible.value,
                        onToggleVisibility: controller.togglePasswordVisibility,
                        textInputAction: TextInputAction.next,
                      ),
                    ),

                    const SizedBox(height: 20.0),

                    // 3. Username Field with Real-Time Availability Indicator
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        UAuthTextField(
                          label: UTexts.username,
                          hintText: '@Mira_Davis',
                          controller: controller.usernameController,
                          textInputAction: TextInputAction.next,
                          onChanged: (val) async {
                            if (val.trim().length >= 3) {
                              await controller.validateUsernameUniqueness();
                            }
                          },
                        ),
                        const SizedBox(height: 6.0),
                        Obx(() {
                          if (controller.isCheckingUsername.value) {
                            return const Row(
                              children: [
                                SizedBox(width: 12, height: 12, child: CircularProgressIndicator(strokeWidth: 1.5, color: UColors.brightSun)),
                                SizedBox(width: 8),
                                Text('Checking...', style: TextStyle(fontFamily: 'Manrope', fontSize: 11.5, color: UColors.coolGray)),
                              ],
                            );
                          }
                          final username = controller.usernameController.text.trim();
                          if (username.length < 3) return const SizedBox.shrink();
                          final available = controller.isUsernameAvailable.value;
                          return Row(
                            children: [
                              Icon(
                                available ? Iconsax.tick_circle5 : Iconsax.close_circle5,
                                size: 14,
                                color: available ? UColors.brightSun : UColors.dustyBlue,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                available ? '@$username is available ✓' : '@$username is taken',
                                style: TextStyle(
                                  fontFamily: 'Manrope',
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                  color: available ? UColors.brightSun : UColors.dustyBlue,
                                ),
                              ),
                            ],
                          );
                        }),
                      ],
                    ),

                    const SizedBox(height: 20.0),

                    // 4. First Name / Last Name Row (Fully Circular Pill Shapes, No Outlines)
                    Row(
                      children: [
                        Expanded(
                          child: _buildCircularPillInput(
                            hintText: UTexts.firstName,
                            controller: controller.firstNameController,
                          ),
                        ),
                        const SizedBox(width: 14.0),
                        Expanded(
                          child: _buildCircularPillInput(
                            hintText: UTexts.lastName,
                            controller: controller.lastNameController,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20.0),

                    // 5. Gender Section (Spacious Full-Width Row of 3 Pill Chips)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          UTexts.gender,
                          textAlign: TextAlign.center,
                          style: textTheme.titleSmall?.copyWith(color: UColors.brightSun) ?? const TextStyle(
                            fontFamily: 'Manrope',
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                            color: UColors.brightSun,
                          ),
                        ),
                        const SizedBox(height: 8.0),
                        Obx(
                          () => Row(
                            children: [
                              Expanded(
                                flex: 3,
                                child: _buildGenderChip(UTexts.male, controller),
                              ),
                              const SizedBox(width: 8.0),
                              Expanded(
                                flex: 4,
                                child: _buildGenderChip(UTexts.female, controller),
                              ),
                              const SizedBox(width: 8.0),
                              Expanded(
                                flex: 6,
                                child: _buildGenderChip(
                                    UTexts.preferNotToSay, controller),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20.0),

                    // 6. Date of Birth * Section (Themed UDobTimelinePicker)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          '${UTexts.dateOfBirth} *',
                          textAlign: TextAlign.center,
                          style: textTheme.titleSmall?.copyWith(color: UColors.brightSun) ?? const TextStyle(
                            fontFamily: 'Manrope',
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                            color: UColors.brightSun,
                          ),
                        ),
                        const SizedBox(height: 8.0),
                        Obx(
                          () => UDobTimelinePicker(
                            selectedDate: controller.dateOfBirth.value,
                            onDateSelected: (date) =>
                                controller.dateOfBirth.value = date,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20.0),

                    // 7. Address ( Optional ) Field (Spacious Multi-line Box)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          UTexts.addressOptional,
                          textAlign: TextAlign.center,
                          style: textTheme.titleSmall?.copyWith(color: UColors.brightSun) ?? const TextStyle(
                            fontFamily: 'Manrope',
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                            color: UColors.brightSun,
                          ),
                        ),
                        const SizedBox(height: 8.0),
                        Container(
                          height: 90.0,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20.0, vertical: 14.0),
                          decoration: BoxDecoration(
                            color: UColors.surface, // Blue Slate #222D49
                            borderRadius: BorderRadius.circular(24.0),
                          ),
                          child: TextField(
                            controller: controller.addressController,
                            maxLines: 3,
                            style: const TextStyle(
                              fontFamily: 'Manrope',
                              fontSize: 14.0,
                              fontWeight: FontWeight.w500,
                              color: UColors.softWhite,
                            ),
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: UColors.surface,
                              hintText: '21st Jump Street, Satellite Town',
                              hintStyle: TextStyle(
                                fontFamily: 'Manrope',
                                fontSize: 13.5,
                                color: UColors.coolGray.withValues(alpha: 0.5),
                              ),
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.zero,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20.0),

                    // 8. Tell us about yourself ( Optional ) Bio Field
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          UTexts.bioOptional,
                          textAlign: TextAlign.center,
                          style: textTheme.titleSmall?.copyWith(color: UColors.brightSun) ?? const TextStyle(
                            fontFamily: 'Manrope',
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                            color: UColors.brightSun,
                          ),
                        ),
                        const SizedBox(height: 8.0),
                        Container(
                          height: 100.0,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20.0, vertical: 14.0),
                          decoration: BoxDecoration(
                            color: UColors.surface, // Blue Slate #222D49
                            borderRadius: BorderRadius.circular(24.0),
                          ),
                          child: TextField(
                            controller: controller.bioController,
                            maxLines: 4,
                            style: const TextStyle(
                              fontFamily: 'Manrope',
                              fontSize: 14.0,
                              fontWeight: FontWeight.w500,
                              color: UColors.softWhite,
                            ),
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: UColors.surface,
                              hintText:
                                  'Tell us a bit about your passions and hobbies...',
                              hintStyle: TextStyle(
                                fontFamily: 'Manrope',
                                fontSize: 13.5,
                                color: UColors.coolGray.withValues(alpha: 0.5),
                              ),
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.zero,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 28.0),

                    // Page Progress Indicator (2 Dots, Dot 1 Active)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          width: 24.0,
                          height: 8.0,
                          decoration: BoxDecoration(
                            color: UColors.brightSun,
                            borderRadius: BorderRadius.circular(4.0),
                          ),
                        ),
                        const SizedBox(width: 8.0),
                        Container(
                          width: 8.0,
                          height: 8.0,
                          decoration: BoxDecoration(
                            color: UColors.coolGray.withValues(alpha: 0.4),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24.0),

                    // Primary "Continue →" Pill Button
                    SizedBox(
                      height: 56.0,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(28.0),
                          boxShadow: [
                            BoxShadow(
                              color: UColors.brightSun.withValues(alpha: 0.35),
                              blurRadius: 16.0,
                              spreadRadius: 1.0,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: ElevatedButton(
                          onPressed: () =>
                              Get.to(() => const SignupInterestsScreen()),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: UColors.brightSun,
                            foregroundColor: UColors.background,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(28.0),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Spacer(),
                              Text(
                                UTexts.uContinue,
                                style: textTheme.titleMedium?.copyWith(
                                  color: UColors.background,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.3,
                                ) ?? const TextStyle(
                                  fontFamily: 'Manrope',
                                  fontSize: 16.0,
                                  fontWeight: FontWeight.w700,
                                  color: UColors.background,
                                  letterSpacing: 0.3,
                                ),
                              ),
                              const Spacer(),
                              Container(
                                width: 34,
                                height: 34,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: UColors.background
                                      .withValues(alpha: 0.12),
                                  border: Border.all(
                                    color: UColors.background
                                        .withValues(alpha: 0.3),
                                    width: 1.2,
                                  ),
                                ),
                                child: const Icon(
                                  Iconsax.arrow_right_1,
                                  size: 18,
                                  color: UColors.background,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 28.0),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Helper widget for fully circular side-by-side pill inputs (First Name, Last Name)
  Widget _buildCircularPillInput({
    required String hintText,
    required TextEditingController controller,
  }) {
    return SizedBox(
      height: 56.0,
      child: TextField(
        controller: controller,
        textAlign: TextAlign.left,
        style: const TextStyle(
          fontFamily: 'Manrope',
          fontSize: 14.5,
          fontWeight: FontWeight.w500,
          color: UColors.softWhite,
        ),
        decoration: InputDecoration(
          filled: true,
          fillColor: UColors.surface, // Blue Slate #222D49
          hintText: hintText,
          hintStyle: TextStyle(
            fontFamily: 'Manrope',
            fontSize: 14.0,
            color: UColors.coolGray.withValues(alpha: 0.5),
          ),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(28.0),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(28.0),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(28.0),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  /// Helper widget for Gender chips
  Widget _buildGenderChip(String genderLabel, SignupController controller) {
    final isSelected = controller.selectedGender.value == genderLabel;

    return GestureDetector(
      onTap: () => controller.setGender(genderLabel),
      child: Container(
        height: 46.0,
        padding: const EdgeInsets.symmetric(horizontal: 4.0),
        decoration: BoxDecoration(
          color: isSelected
              ? UColors.brightSun
              : UColors.surface, // Bright Sun vs Blue Slate #222D49
          borderRadius: BorderRadius.circular(23.0),
        ),
        child: Center(
          child: Text(
            genderLabel,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Manrope',
              fontSize: 12.0,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              color: isSelected ? UColors.background : UColors.softWhite,
            ),
          ),
        ),
      ),
    );
  }
}

typedef SignupProfileScreen = USignupProfileScreen;
