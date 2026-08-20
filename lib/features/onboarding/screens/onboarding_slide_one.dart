import 'package:flutter/material.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/text_strings.dart';
import '../../../utils/theme/custom/text_theme.dart';
import '../widgets/orbit_hero.dart';

class UOnboardingSlideOne extends StatelessWidget {
  const UOnboardingSlideOne({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      color: UColors.background, // Big Stone #141D38
      width: double.infinity,
      height: double.infinity,
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 16),

            // Top Hero Orbit Radar Area
            const Expanded(
              flex: 55,
              child: UOrbitHero(),
            ),

            const SizedBox(height: 12),

            // Middle Typography Section
            Expanded(
              flex: 45,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    // Hogiva Display Headline ("LET'S CONNECT / IN ONE PLACE")
                    Text(
                      UTexts.onBoardingTitle1,
                      textAlign: TextAlign.center,
                      style: textTheme.displayLarge?.copyWith(
                        fontFamily: 'Hogiva',
                        fontSize: 50.0,
                        fontWeight: FontWeight.normal,
                        color: UColors.softWhite,
                        height: 1.15,
                        letterSpacing: 1.5,
                      ) ?? const TextStyle(
                        fontFamily: 'Hogiva',
                        fontSize: 50.0,
                        fontWeight: FontWeight.normal,
                        color: UColors.softWhite,
                        height: 1.15,
                        letterSpacing: 1.5,
                      ),
                    ),

                    const SizedBox(height: 14),

                    // Inline Script Tagline: "Unfold the inner social you"
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: 'Unfold',
                            style: textTheme.scriptAccentGold.copyWith(
                              fontSize: 28.0,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                          TextSpan(
                            text: ' ${UTexts.onBoardingSubTitle1}',
                            style: textTheme.bodyLarge?.copyWith(
                              fontSize: 16.0,
                              fontWeight: FontWeight.w400,
                              color: UColors.coolGray,
                              letterSpacing: 0.5,
                            ) ?? const TextStyle(
                              fontFamily: 'Manrope',
                              fontSize: 16.0,
                              fontWeight: FontWeight.w400,
                              color: UColors.coolGray,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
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

typedef OnboardingSlideOne = UOnboardingSlideOne;
