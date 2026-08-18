import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/image_strings.dart';
import '../../../utils/device/device_utility.dart';
import '../controllers/auth_controller.dart';
import '../widgets/auth_text_field.dart';
import '../widgets/wave_panel_background.dart';
import 'signup_profile_screen.dart';

/// SignInScreen: Two-tone organic wave panel layout for UnFold user authentication.
class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AuthController());
    final screenHeight = UDeviceUtils.getScreenHeight();

    return Scaffold(
      backgroundColor: UColors.background, // Big Stone #141D38
      body: Stack(
        children: [
          // 1. Two-Tone Wave Background
          const WavePanelBackground(upperHeightRatio: 0.38),

          // 2. Main Content Layout
          SafeArea(
            child: Column(
              children: [
                // ── Top Header Bar (UnFold Logo Mark & "Sign Up" Link) ──
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
                  child: Row(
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

                      // "Sign Up" Text Link Button (Caveat Script Font)
                      TextButton(
                        onPressed: () => Get.to(() => const SignupProfileScreen()),
                        style: TextButton.styleFrom(
                          foregroundColor: UColors.background,
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        ),
                        child: const Text(
                          'Sign Up',
                          style: TextStyle(
                            fontFamily: 'Caveat',
                            fontSize: 22.0,
                            fontWeight: FontWeight.w700,
                            color: UColors.background, // Big Stone #141D38
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // ── Upper Panel Header Text (Headline & Subtitle) ──
                SizedBox(height: screenHeight * 0.02),
                const Text(
                  'SIGN IN',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Hogiva', // Hogiva display font per user directive
                    fontSize: 42.0,
                    fontWeight: FontWeight.normal,
                    color: UColors.background, // Big Stone #141D38
                    letterSpacing: 2.0,
                  ),
                ),

                const SizedBox(height: 8.0),

                // Subtitle: "Been So long...Missed UNFOLDING with You"
                RichText(
                  textAlign: TextAlign.center,
                  text: const TextSpan(
                    style: TextStyle(
                      fontFamily: 'Manrope',
                      fontSize: 14.5,
                      fontWeight: FontWeight.w500,
                      color: UColors.background, // Big Stone #141D38
                    ),
                    children: [
                      TextSpan(text: 'Been So long...Missed '),
                      TextSpan(
                        text: 'UNFOLDING ',
                        style: TextStyle(
                          fontFamily: 'Caveat',
                          fontSize: 22.0,
                          fontWeight: FontWeight.w700,
                          fontStyle: FontStyle.italic,
                          color: UColors.background,
                        ),
                      ),
                      TextSpan(text: 'with You'),
                    ],
                  ),
                ),

                // ── Lower Form Area (Scrollable) ──
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 28.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(height: screenHeight * 0.04),

                        // Error Banner (if present)
                        Obx(() {
                          if (controller.errorMessage.value == null) {
                            return const SizedBox.shrink();
                          }
                          return Container(
                            margin: const EdgeInsets.only(bottom: 16.0),
                            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                            decoration: BoxDecoration(
                              color: UColors.error.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(14.0),
                              border: Border.all(
                                color: UColors.error.withValues(alpha: 0.4),
                                width: 1.0,
                              ),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.error_outline, color: UColors.error, size: 20),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    controller.errorMessage.value!,
                                    style: const TextStyle(
                                      fontFamily: 'Manrope',
                                      fontSize: 13.5,
                                      color: UColors.error,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),

                        // Email Field (Center-aligned text and hint)
                        AuthTextField(
                          label: 'Email',
                          hintText: 'you@example.com',
                          controller: controller.emailController,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                        ),

                        const SizedBox(height: 20.0),

                        // Password Field (Center-aligned text and hint)
                        Obx(
                          () => AuthTextField(
                            label: 'Password',
                            hintText: '••••••••',
                            controller: controller.passwordController,
                            isPassword: true,
                            isObscured: !controller.isPasswordVisible.value,
                            onToggleVisibility: controller.togglePasswordVisibility,
                            textInputAction: TextInputAction.done,
                          ),
                        ),

                        // Forgot Password Link
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {
                              Get.snackbar(
                                'Forgot Password',
                                'Password reset link will be sent to your email.',
                                snackPosition: SnackPosition.BOTTOM,
                                backgroundColor: UColors.surfaceElevated,
                                colorText: UColors.softWhite,
                              );
                            },
                            style: TextButton.styleFrom(
                              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                            ),
                            child: const Text(
                              'Forgot Password?',
                              style: TextStyle(
                                fontFamily: 'Manrope',
                                fontSize: 13.0,
                                fontWeight: FontWeight.w500,
                                color: UColors.dustyBlue,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 20.0),

                        // Primary "Sign In" Button
                        Obx(() {
                          final isLoading = controller.isLoading.value;

                          return Container(
                            height: 60.0,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30.0),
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
                              onPressed: isLoading ? null : controller.signInWithEmail,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: UColors.brightSun,
                                foregroundColor: UColors.background,
                                disabledBackgroundColor: UColors.brightSun.withValues(alpha: 0.6),
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30.0),
                                ),
                                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 14.0),
                              ),
                              child: isLoading
                                  ? const SizedBox(
                                      width: 24,
                                      height: 24,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2.5,
                                        color: UColors.background,
                                      ),
                                    )
                                  : const Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Iconsax.login_1,
                                          size: 20.0,
                                          color: UColors.background,
                                        ),
                                        SizedBox(width: 10.0),
                                        Text(
                                          'Sign In',
                                          style: TextStyle(
                                            fontFamily: 'Manrope',
                                            fontSize: 16.0,
                                            fontWeight: FontWeight.w700,
                                            color: UColors.background,
                                            letterSpacing: 0.3,
                                          ),
                                        ),
                                      ],
                                    ),
                            ),
                          );
                        }),

                        const SizedBox(height: 28.0),

                        // "or Sign In with" Divider
                        Row(
                          children: [
                            Expanded(
                              child: Divider(
                                color: UColors.slateGray.withValues(alpha: 0.3),
                                thickness: 1.0,
                              ),
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16.0),
                              child: Text(
                                'or Sign In with',
                                style: TextStyle(
                                  fontFamily: 'Manrope',
                                  fontSize: 13.0,
                                  fontWeight: FontWeight.w500,
                                  color: UColors.slateGray,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Divider(
                                color: UColors.slateGray.withValues(alpha: 0.3),
                                thickness: 1.0,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 24.0),

                        // Google Sign-In Circular Button
                        Center(
                          child: GestureDetector(
                            onTap: controller.signInWithGoogle,
                            child: Container(
                              width: 56.0,
                              height: 56.0,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: UColors.surface, // Blue Slate #222D49
                                border: Border.all(
                                  color: UColors.border.withValues(alpha: 0.4),
                                  width: 1.2,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.3),
                                    blurRadius: 12.0,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Center(
                                child: Image.asset(
                                  UImages.google,
                                  width: 26.0,
                                  height: 26.0,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 24.0),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
