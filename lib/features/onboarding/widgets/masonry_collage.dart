import 'package:flutter/material.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/image_strings.dart';

/// UMasonryCollage: 8-tile dense, overlapping, rotated photo collage for Onboarding Slide 2.
/// All positions, sizes, and offsets are computed proportionally from available container width & height.
class UMasonryCollage extends StatelessWidget {
  const UMasonryCollage({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final h = constraints.maxHeight;

        return ClipRect(
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // ── 1. BACKGROUND TILES (Dimmed & Tilted) ──

              // Top-Left: Jeep / Safari (ob2_1.jpg)
              _buildTile(
                imagePath: UImages.onBoardingCollage1,
                left: -w * 0.04,
                top: -h * 0.02,
                width: w * 0.38,
                height: h * 0.36,
                rotationAngle: -0.05,
                opacity: 0.50,
                borderRadius: 14.0,
              ),

              // Top-Center: Coast / Beach (ob2_2.jpg)
              _buildTile(
                imagePath: UImages.onBoardingCollage2,
                left: w * 0.30,
                top: -h * 0.03,
                width: w * 0.40,
                height: h * 0.32,
                rotationAngle: 0.03,
                opacity: 0.45,
                borderRadius: 14.0,
              ),

              // Top-Right: Astronaut (ob2_3.jpg)
              _buildTile(
                imagePath: UImages.onBoardingCollage3,
                left: w * 0.65,
                top: -h * 0.02,
                width: w * 0.40,
                height: h * 0.36,
                rotationAngle: -0.04,
                opacity: 0.50,
                borderRadius: 14.0,
              ),

              // Mid-Left: Abstract Paint (ob2_5.jpg)
              _buildTile(
                imagePath: UImages.onBoardingCollage5,
                left: -w * 0.05,
                top: h * 0.30,
                width: w * 0.36,
                height: h * 0.36,
                rotationAngle: 0.04,
                opacity: 0.50,
                borderRadius: 14.0,
              ),

              // Mid-Right: Red Circle Portrait (ob2_6.jpg)
              _buildTile(
                imagePath: UImages.onBoardingCollage6,
                left: w * 0.66,
                top: h * 0.31,
                width: w * 0.39,
                height: h * 0.36,
                rotationAngle: -0.05,
                opacity: 0.50,
                borderRadius: 14.0,
              ),

              // Bottom-Left: Warm Backlit Portrait (ob2_7.jpg)
              _buildTile(
                imagePath: UImages.onBoardingCollage7,
                left: -w * 0.02,
                top: h * 0.60,
                width: w * 0.48,
                height: h * 0.38,
                rotationAngle: -0.04,
                opacity: 0.55,
                borderRadius: 16.0,
              ),

              // Bottom-Right: Pizza / Food (ob2_8.jpg)
              _buildTile(
                imagePath: UImages.onBoardingCollage8,
                left: w * 0.42,
                top: h * 0.60,
                width: w * 0.60,
                height: h * 0.38,
                rotationAngle: 0.04,
                opacity: 0.55,
                borderRadius: 16.0,
              ),

              // ── 2. FEATURED TILE (Dominant, Full Opacity, Bright Sun Border) ──
              Positioned(
                left: w * 0.26,
                top: h * 0.22,
                width: w * 0.48,
                height: h * 0.46,
                child: Transform.rotate(
                  angle: -0.02,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20.0),
                      border: Border.all(
                        color: UColors.brightSun,
                        width: 2.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: UColors.brightSun.withValues(alpha: 0.35),
                          blurRadius: 18.0,
                          spreadRadius: 1.0,
                          offset: const Offset(0, 4),
                        ),
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.6),
                          blurRadius: 20.0,
                          spreadRadius: 2.0,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(17.5),
                      child: Image.asset(
                        UImages.onBoardingCollageFeatured,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: UColors.surfaceElevated,
                            child: const Icon(Icons.image,
                                color: UColors.textMuted),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),

              // ── 3. BOTTOM GRADIENT VIGNETTE FADE ──
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                height: h * 0.35,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        UColors.background.withValues(alpha: 0.0),
                        UColors.background.withValues(alpha: 0.75),
                        UColors.background,
                      ],
                      stops: const [0.0, 0.6, 1.0],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTile({
    required String imagePath,
    required double left,
    required double top,
    required double width,
    required double height,
    required double rotationAngle,
    required double opacity,
    required double borderRadius,
  }) {
    return Positioned(
      left: left,
      top: top,
      width: width,
      height: height,
      child: Transform.rotate(
        angle: rotationAngle,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(borderRadius),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.4),
                blurRadius: 12.0,
                spreadRadius: 1.0,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(borderRadius),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Opacity(
                  opacity: opacity,
                  child: Image.asset(
                    imagePath,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: UColors.surface,
                        child:
                            const Icon(Icons.image, color: UColors.textMuted),
                      );
                    },
                  ),
                ),
                Container(
                  color: UColors.midnight.withValues(alpha: 0.25),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

typedef MasonryCollage = UMasonryCollage;
