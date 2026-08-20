import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/image_strings.dart';
import '../../../utils/constants/interests.dart';
import '../../../utils/constants/text_strings.dart';
import '../controllers/signup_controller.dart';
import '../widgets/interest_tile.dart';

/// USignupInterestsScreen: Signup Step 2 of 2 (Interests Selection) matching reference mockup.
class USignupInterestsScreen extends StatelessWidget {
  const USignupInterestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = SignupController.instance;
    final textTheme = Theme.of(context).textTheme;

    // Group the 20 interest items into alternating rows of 2 items and 3 items matching reference mockup
    final List<List<UInterestItem>> interestRows = [
      [UNavInterests.items[0], UNavInterests.items[1]], // Photography, Music (2)
      [UNavInterests.items[2], UNavInterests.items[3], UNavInterests.items[4]], // Travel, Art, Fitness (3)
      [UNavInterests.items[5], UNavInterests.items[6]], // Food & Cooking, Gaming (2)
      [UNavInterests.items[7], UNavInterests.items[8], UNavInterests.items[9]], // Technology, Nature, Pets (3)
      [UNavInterests.items[10], UNavInterests.items[11]], // Movies & TV, Books (2)
      [UNavInterests.items[12], UNavInterests.items[13], UNavInterests.items[14]], // Sports, Dance, Yoga (3)
      [UNavInterests.items[15], UNavInterests.items[16]], // Architecture, Science (2)
      [UNavInterests.items[17], UNavInterests.items[18], UNavInterests.items[19]], // Comedy, Wellness, Fashion (3)
    ];

    return Scaffold(
      backgroundColor: UColors.background, // Big Stone #141D38
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Top Bar (UnFold Badge, Back Link, Selection Counter) ──
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // App Logo Mark inside rounded dark square
                  Container(
                    width: 44.0,
                    height: 44.0,
                    decoration: BoxDecoration(
                      color: UColors.surface, // Blue Slate #222D49
                      borderRadius: BorderRadius.circular(14.0),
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

                  // Right Column: "< Profile Details" Back Link & Selection Counter
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      GestureDetector(
                        onTap: () => Get.back(),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.arrow_back_ios_new_rounded,
                              size: 13.0,
                              color: UColors.coolGray,
                            ),
                            const SizedBox(width: 4.0),
                            Text(
                              'Profile Details',
                              style: textTheme.bodySmall?.copyWith(color: UColors.coolGray) ?? const TextStyle(
                                fontFamily: 'Manrope',
                                fontSize: 13.5,
                                fontWeight: FontWeight.w500,
                                color: UColors.coolGray,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 8.0),

                      // Live Selection Counter Pill ("X of 5 selected")
                      Obx(
                        () => Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
                          decoration: BoxDecoration(
                            color: UColors.surface, // Blue Slate #222D49
                            borderRadius: BorderRadius.circular(16.0),
                          ),
                          child: Text(
                            '${controller.selectedInterests.length} of 5 selected',
                            style: textTheme.labelMedium?.copyWith(color: UColors.softWhite) ?? const TextStyle(
                              fontFamily: 'Manrope',
                              fontSize: 12.0,
                              fontWeight: FontWeight.w600,
                              color: UColors.softWhite,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 24.0),

              // ── Headline & Subtitle ──
              Text(
                UTexts.pickYourInterests,
                style: textTheme.headlineLarge?.copyWith(
                  fontFamily: 'Hogiva',
                  fontSize: 32.0,
                  height: 1.05,
                  letterSpacing: 1.5,
                ) ?? const TextStyle(
                  fontFamily: 'Hogiva', // Hogiva display font
                  fontSize: 32.0,
                  fontWeight: FontWeight.normal,
                  height: 1.05,
                  color: UColors.softWhite,
                  letterSpacing: 1.5,
                ),
              ),

              const SizedBox(height: 8.0),

              Text(
                UTexts.selectFiveInterests,
                style: textTheme.bodyMedium?.copyWith(color: UColors.coolGray) ?? const TextStyle(
                  fontFamily: 'Manrope',
                  fontSize: 13.5,
                  fontWeight: FontWeight.w400,
                  color: UColors.coolGray,
                ),
              ),

              const SizedBox(height: 20.0),

              // ── Alternating 2-item & 3-item Masonry Grid (Scrollable) ──
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Obx(() {
                    final selectedCount = controller.selectedInterests.length;

                    return Column(
                      children: interestRows.map((rowItems) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10.0),
                          child: Row(
                            children: rowItems.map((item) {
                              final isSelected = controller.selectedInterests.contains(item.id);
                              final isDisabled = !isSelected && selectedCount >= 5;

                              return Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                  child: UInterestTile(
                                    item: item,
                                    isSelected: isSelected,
                                    isDisabled: isDisabled,
                                    onTap: () => controller.toggleInterest(item.id),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        );
                      }).toList(),
                    );
                  }),
                ),
              ),

              const SizedBox(height: 14.0),

              // Page Progress Indicator (2 Dots, Dot 2 Active)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 8.0,
                    height: 8.0,
                    decoration: BoxDecoration(
                      color: UColors.coolGray.withValues(alpha: 0.4),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8.0),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: 24.0,
                    height: 8.0,
                    decoration: BoxDecoration(
                      color: UColors.brightSun,
                      borderRadius: BorderRadius.circular(4.0),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18.0),

              // Primary "Unfold →" Pill Button (Always enabled for frontend preview navigation)
              Obx(() {
                final isLoading = controller.isLoading.value;

                return SizedBox(
                  width: double.infinity,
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
                      onPressed: isLoading ? null : controller.completeSignup,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: UColors.brightSun,
                        foregroundColor: UColors.background,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(28.0),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 24),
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
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Spacer(),
                                Text(
                                  UTexts.appName,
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

              const SizedBox(height: 12.0),
            ],
          ),
        ),
      ),
    );
  }
}

typedef SignupInterestsScreen = USignupInterestsScreen;
