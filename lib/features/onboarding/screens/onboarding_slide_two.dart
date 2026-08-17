import 'package:flutter/material.dart';
import '../../../utils/constants/colors.dart';
import '../widgets/masonry_collage.dart';

class OnboardingSlideTwo extends StatelessWidget {
  const OnboardingSlideTwo({super.key});

  @override
  Widget build(BuildContext context) {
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
              child: MasonryCollage(),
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
                    const Text(
                      "CONNECT WITH\nPEOPLE EASILY",
                      textAlign: TextAlign.left,
                      style: TextStyle(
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
                    const Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: 'Explore ',
                            style: TextStyle(
                              fontFamily: 'Caveat',
                              fontSize: 28.0,
                              fontWeight: FontWeight.bold,
                              color: UColors.brightSun,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                          TextSpan(
                            text: ' posts across every interest',
                            style: TextStyle(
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
