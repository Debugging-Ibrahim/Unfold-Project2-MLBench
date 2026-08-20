import 'package:flutter/material.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/device/device_utility.dart';

/// UWavePanelBackground: Two-tone background featuring a Bright Sun upper panel
/// with a smooth, organic wave bottom edge matching the Figma reference design.
class UWavePanelBackground extends StatelessWidget {
  const UWavePanelBackground({
    super.key,
    this.upperHeightRatio = 0.38,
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
            clipper: _OrganicWaveClipper(),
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

typedef WavePanelBackground = UWavePanelBackground;

/// Custom Clipper creating an organic, asymmetric wave curve bottom edge matching Figma reference
class _OrganicWaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final w = size.width;
    final h = size.height;

    final path = Path();
    path.lineTo(0, h * 0.70);

    // Smooth cubic bezier for left dip and center rise
    path.cubicTo(
      w * 0.08, h * 0.88,
      w * 0.22, h * 0.94,
      w * 0.48, h * 0.78,
    );

    // Smooth cubic bezier for right organic swoop
    path.cubicTo(
      w * 0.65, h * 0.68,
      w * 0.78, h * 0.96,
      w, h * 0.60,
    );

    path.lineTo(w, 0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
