import 'package:flutter/material.dart';
import '../../../utils/constants/colors.dart';
import '../widgets/orbit_hero.dart';

class OnboardingSlideOne extends StatelessWidget {
  const OnboardingSlideOne({super.key});

  @override
  Widget build(BuildContext context) {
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
              child: OrbitHero(),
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
                    const Text(
                      "LET'S CONNECT\nIN ONE PLACE",
                      textAlign: TextAlign.center,
                      style: TextStyle(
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
                    const Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: 'Unfold',
                            style: TextStyle(
                              fontFamily: 'Caveat',
                              fontSize: 28.0,
                              fontWeight: FontWeight.bold,
                              color: UColors.brightSun,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                          TextSpan(
                            text: ' the inner social you',
                            style: TextStyle(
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
