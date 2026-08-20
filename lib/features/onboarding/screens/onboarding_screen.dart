import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/text_strings.dart';
import '../controllers/onboarding_controller.dart';
import '../widgets/onboarding_progress_dots.dart';
import 'onboarding_slide_one.dart';
import 'onboarding_slide_two.dart';

class UOnboardingScreen extends StatelessWidget {
  const UOnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnboardingController());
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: UColors.background, // Big Stone #141D38
      body: SafeArea(
        child: Stack(
          children: [
            // 1. PageView Content (Slide 1 + Slide 2)
            PageView(
              controller: controller.pageController,
              onPageChanged: controller.updatePageIndicator,
              children: const [
                UOnboardingSlideOne(),
                UOnboardingSlideTwo(),
              ],
            ),

            // 2. Top Bar (Skip Button)
            Positioned(
              top: 12,
              right: 16,
              child: TextButton(
                onPressed: controller.skipPage,
                style: TextButton.styleFrom(
                  foregroundColor: UColors.slateGray,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                ),
                child: Text(
                  UTexts.skip,
                  style: textTheme.bodySmall?.copyWith(color: UColors.slateGray) ?? const TextStyle(
                    fontFamily: 'Manrope',
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: UColors.slateGray,
                  ),
                ),
              ),
            ),

            // 3. Bottom Controls Area (Progress Dots + Full Width CTA Button)
            Positioned(
              left: 24,
              right: 24,
              bottom: 24,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Page Progress Indicator (3 Dots)
                  Obx(
                    () => UOnboardingProgressDots(
                      currentPage: controller.currentPage.value,
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Dynamic Pill CTA Button ("Connect Now" / "Get Started")
                  Obx(() {
                    final buttonText = controller.currentPage.value == 0 ? UTexts.connectNow : UTexts.getStarted;

                    return SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(28),
                          boxShadow: [
                            BoxShadow(
                              color: UColors.brightSun.withValues(alpha: 0.35),
                              blurRadius: 16,
                              spreadRadius: 1,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: ElevatedButton(
                          onPressed: controller.nextPage,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: UColors.brightSun,
                            foregroundColor: UColors.background,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(28),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Spacer(),
                              Text(
                                buttonText,
                                style: textTheme.titleMedium?.copyWith(
                                  color: UColors.background,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.3,
                                ) ?? const TextStyle(
                                  fontFamily: 'Manrope',
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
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
                                  color: UColors.background.withValues(alpha: 0.12),
                                  border: Border.all(
                                    color: UColors.background.withValues(alpha: 0.3),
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
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

typedef OnboardingScreen = UOnboardingScreen;
