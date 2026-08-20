import 'package:flutter/material.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/text_strings.dart';
import '../../../utils/theme/custom/text_theme.dart';
import '../widgets/masonry_collage.dart';

class UOnboardingSlideTwo extends StatelessWidget {
  const UOnboardingSlideTwo({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      color: UColors.background, // Big Stone #141D38
      width: double.infinity,
      height: double.infinity,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Hero Masonry Collage Area (~58% vertical flex)
            const Expanded(
              flex: 58,
              child: UMasonryCollage(),
            ),

            // Middle Typography Section (Left Aligned per Figma design)
            Expanded(
              flex: 42,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const SizedBox(height: 8),

                    // Headline ("CONNECT WITH / PEOPLE EASILY")
                    Text(
                      UTexts.onBoardingTitle2,
                      textAlign: TextAlign.left,
                      style: textTheme.displayLarge?.copyWith(
                        fontFamily: 'Hogiva',
                        fontSize: 44.0,
                        fontWeight: FontWeight.normal,
                        color: UColors.softWhite,
                        height: 1.12,
                        letterSpacing: 1.5,
                      ) ?? const TextStyle(
                        fontFamily: 'Hogiva',
                        fontSize: 44.0,
                        fontWeight: FontWeight.normal,
                        color: UColors.softWhite,
                        height: 1.12,
                        letterSpacing: 1.5,
                      ),
                    ),

                    const SizedBox(height: 14),

                    // Tagline: "Explore posts across every interest"
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: 'Explore ',
                            style: textTheme.scriptAccentGold.copyWith(
                              fontSize: 28.0,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                          TextSpan(
                            text: UTexts.onBoardingSubTitle2,
                            style: textTheme.bodyLarge?.copyWith(
                              fontSize: 16.0,
                              fontWeight: FontWeight.w400,
                              color: UColors.coolGray,
                              letterSpacing: 0.3,
                            ) ?? const TextStyle(
                              fontFamily: 'Manrope',
                              fontSize: 16.0,
                              fontWeight: FontWeight.w400,
                              color: UColors.coolGray,
                              letterSpacing: 0.3,
                            ),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.left,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

typedef OnboardingSlideTwo = UOnboardingSlideTwo;
