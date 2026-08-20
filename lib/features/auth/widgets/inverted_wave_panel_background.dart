import 'package:flutter/material.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/device/device_utility.dart';

/// UInvertedWavePanelBackground: Two-tone background featuring a Bright Sun (#FCDB32) upper panel
/// with an organic wave bottom edge dipping over the Big Stone (#141D38) lower background.
class UInvertedWavePanelBackground extends StatelessWidget {
  const UInvertedWavePanelBackground({
    super.key,
    this.upperHeightRatio = 0.35,
  });

  /// Fraction of total screen height occupied by the upper Bright Sun panel
  final double upperHeightRatio;

  @override
  Widget build(BuildContext context) {
    final screenHeight = UDeviceUtils.getScreenHeight();
    final panelHeight = screenHeight * upperHeightRatio;

    return SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: Stack(
        children: [
          // 1. Lower Panel: Solid Big Stone (#141D38) background
          Container(
            color: UColors.background,
          ),

          // 2. Upper Panel: Bright Sun (#FCDB32) with organic wave clipper
          ClipPath(
            clipper: _OrganicInvertedWaveClipper(),
            child: Container(
              height: panelHeight,
              width: double.infinity,
              color: UColors.brightSun,
            ),
          ),
        ],
      ),
    );
  }
}

typedef InvertedWavePanelBackground = UInvertedWavePanelBackground;

/// Custom Clipper creating an organic, asymmetric wave curve bottom edge matching the reference mockup
class _OrganicInvertedWaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final w = size.width;
    final h = size.height;

    final path = Path();
    path.lineTo(0, h * 0.78);

    // Smooth cubic bezier for left dip and center rise
    path.cubicTo(
      w * 0.15, h * 0.94,
      w * 0.35, h * 0.98,
      w * 0.58, h * 0.85,
    );

    // Smooth cubic bezier for right organic swoop
    path.cubicTo(
      w * 0.75, h * 0.74,
      w * 0.88, h * 0.92,
      w, h * 0.72,
    );

    path.lineTo(w, 0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
