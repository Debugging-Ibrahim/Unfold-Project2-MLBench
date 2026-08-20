import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/text_strings.dart';
import '../../../utils/device/device_utility.dart';

/// UFeedEmptyState: Empty state widget matching reference mockup Image 2.
/// Features envelope graphic, Boldonse "YOUR FEED IS EMPTY" headline, and Explore Creators CTA button.
class UFeedEmptyState extends StatelessWidget {
  const UFeedEmptyState({
    super.key,
    required this.onExplorePressed,
  });

  final VoidCallback onExplorePressed;

  @override
  Widget build(BuildContext context) {
    final screenHeight = UDeviceUtils.getScreenHeight();
    final textTheme = Theme.of(context).textTheme;

    return Container(
      constraints: BoxConstraints(
        minHeight: screenHeight * 0.48, // Vertically centers empty state in available viewport space
      ),
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // ── Large Envelope + Plus Graphic Circle ──
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 120.0,
                height: 120.0,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: UColors.surface, // Blue Slate #222D49
                ),
                child: const Icon(
                  Iconsax.sms_tracking,
                  size: 54.0,
                  color: UColors.coolGray,
                ),
              ),
              Positioned(
                top: 26.0,
                right: 26.0,
                child: Container(
                  width: 24.0,
                  height: 24.0,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: UColors.background,
                  ),
                  child: const Icon(
                    Icons.add_circle_rounded,
                    size: 22.0,
                    color: UColors.brightSun, // Bright Sun #FCDB32
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 28.0),

          // ── Headline: "YOUR FEED IS EMPTY" in Boldonse Font ──
          Text(
            UTexts.yourFeedIsEmpty,
            textAlign: TextAlign.center,
            style: textTheme.headlineLarge ?? const TextStyle(
              fontFamily: 'Boldonse',
              fontSize: 32.0,
              fontWeight: FontWeight.normal,
              height: 1.5,
              color: UColors.softWhite,
              letterSpacing: 1.0,
            ),
          ),

          const SizedBox(height: 14.0),

          // Subtitle Supporting Text
          Text(
            UTexts.followSomeoneToUnfold,
            textAlign: TextAlign.center,
            style: textTheme.bodyMedium ?? const TextStyle(
              fontFamily: 'Manrope',
              fontSize: 13.5,
              fontWeight: FontWeight.w400,
              color: UColors.coolGray,
              height: 1.4,
            ),
          ),

          const SizedBox(height: 28.0),

          // ── CTA Button: "Explore Creators" ──
          SizedBox(
            height: 52.0,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(26.0),
                boxShadow: [
                  BoxShadow(
                    color: UColors.brightSun.withValues(alpha: 0.35),
                    blurRadius: 14.0,
                    spreadRadius: 1.0,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ElevatedButton(
                onPressed: onExplorePressed,
                style: ElevatedButton.styleFrom(
                  backgroundColor: UColors.brightSun, // Bright Sun #FCDB32
                  foregroundColor: UColors.background,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(26.0),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 28.0),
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
          ),
        ],
      ),
    );
  }
}

typedef FeedEmptyState = UFeedEmptyState;
