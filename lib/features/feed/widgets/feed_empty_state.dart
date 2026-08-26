import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/text_strings.dart';
import '../../../utils/device/device_utility.dart';

/// UFeedEmptyState: Bold, editorial empty state widget matching Unfold's design system.
/// Features a signature bright accent line divider, Boldonse headline, and Explore Creators CTA button.
class UFeedEmptyState extends StatelessWidget {
  const UFeedEmptyState({
    super.key,
    required this.onExplorePressed,
  });

  final VoidCallback onExplorePressed;

  @override
  Widget build(BuildContext context) {
    final screenHeight = UDeviceUtils.getScreenHeight();

    return Container(
      constraints: BoxConstraints(
        minHeight: screenHeight * 0.45,
      ),
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // ── Large Envelope + Plus Graphic Circle ──
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 110.0,
                height: 110.0,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: UColors.surface, // Blue Slate #222D49
                ),
                child: const Icon(
                  Iconsax.gallery_slash,
                  size: 48.0,
                  color: UColors.coolGray,
                ),
              ),
              Positioned(
                top: 20.0,
                right: 20.0,
                child: Container(
                  width: 26.0,
                  height: 26.0,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: UColors.background,
                  ),
                  child: const Icon(
                    Icons.add_circle_rounded,
                    size: 24.0,
                    color: UColors.brightSun, // Bright Sun #FCDB32
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 24.0),

          // ── Signature Bold Accent Line Divider ──
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40.0),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 2.0,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.transparent,
                          UColors.brightSun.withValues(alpha: 0.6),
                        ],
                      ),
                    ),
                  ),
                ),
                Container(
                  width: 8.0,
                  height: 8.0,
                  margin: const EdgeInsets.symmetric(horizontal: 12.0),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: UColors.brightSun,
                    boxShadow: [
                      BoxShadow(
                        color: UColors.brightSun,
                        blurRadius: 8.0,
                        spreadRadius: 1.0,
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Container(
                    height: 2.0,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          UColors.brightSun.withValues(alpha: 0.6),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24.0),

          // ── Headline: "YOUR FEED IS QUIET" in Boldonse Font ──
          const Text(
            UTexts.yourFeedIsEmpty,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Boldonse',
              fontSize: 30.0,
              fontWeight: FontWeight.normal,
              height: 1.3,
              color: UColors.softWhite,
              letterSpacing: 1.0,
            ),
          ),

          const SizedBox(height: 12.0),

          // Subtitle Supporting Text
          const Text(
            UTexts.followSomeoneToUnfold,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Manrope',
              fontSize: 13.5,
              fontWeight: FontWeight.w400,
              color: UColors.coolGray,
              height: 1.45,
            ),
          ),

          const SizedBox(height: 28.0),

          // ── CTA Button: "Explore Creators" ──
          GestureDetector(
            onTap: onExplorePressed,
            child: Container(
              height: 50.0,
              padding: const EdgeInsets.symmetric(horizontal: 28.0),
              decoration: BoxDecoration(
                color: UColors.brightSun,
                borderRadius: BorderRadius.circular(25.0),
                boxShadow: [
                  BoxShadow(
                    color: UColors.brightSun.withValues(alpha: 0.35),
                    blurRadius: 14.0,
                    spreadRadius: 1.0,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Iconsax.search_normal_1,
                    size: 18.0,
                    color: UColors.background,
                  ),
                  SizedBox(width: 8.0),
                  Text(
                    UTexts.exploreCreators,
                    style: TextStyle(
                      fontFamily: 'Manrope',
                      fontSize: 15.0,
                      fontWeight: FontWeight.w700,
                      color: UColors.background,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

typedef FeedEmptyState = UFeedEmptyState;
