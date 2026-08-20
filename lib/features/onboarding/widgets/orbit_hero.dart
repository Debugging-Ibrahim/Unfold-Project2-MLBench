import 'dart:math';
import 'package:flutter/material.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/image_strings.dart';

/// The central Orbit Hero component with a prominent radar web background,
/// a large central hub photo, and 4 orbiting avatar photos with Bright Sun glow rings.
class UOrbitHero extends StatelessWidget {
  const UOrbitHero({super.key});

  @override
  Widget build(BuildContext context) {
    // Fixed bold sizes for prominent display
    const double hubSize = 140.0;
    const double av1Size = 66.0; // ~11 o'clock
    const double av2Size = 72.0; // ~1–2 o'clock
    const double av3Size = 60.0; // ~9 o'clock
    const double av4Size = 66.0; // ~4–5 o'clock

    // Offsets from hub center
    const double av1Dx = -90.0;
    const double av1Dy = -95.0;

    const double av2Dx = 105.0;
    const double av2Dy = -70.0;

    const double av3Dx = -115.0;
    const double av3Dy = 35.0;

    const double av4Dx = 95.0;
    const double av4Dy = 90.0;

    return Center(
      child: SizedBox(
        width: 340.0,
        height: 320.0,
        child: Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            // 1. Radar Web & Particle Background
            const Positioned.fill(
              child: CustomPaint(
                painter: OrbitWebPainter(),
              ),
            ),

            // 2. Central Hub Photo (ob1_1.jpg)
            _buildCircularAvatar(
              imagePath: UImages.onBoardingOrbitHub,
              size: hubSize,
              borderWidth: 3.0,
              glowRadius: 20.0,
              glowOpacity: 0.5,
            ),

            // 3. Orbiting Avatar 1 (~11 o'clock)
            Transform.translate(
              offset: const Offset(av1Dx, av1Dy),
              child: _buildCircularAvatar(
                imagePath: UImages.onBoardingOrbitAvatar1,
                size: av1Size,
                borderWidth: 2.2,
                glowRadius: 14.0,
                glowOpacity: 0.4,
              ),
            ),

            // 4. Orbiting Avatar 2 (~1–2 o'clock)
            Transform.translate(
              offset: const Offset(av2Dx, av2Dy),
              child: _buildCircularAvatar(
                imagePath: UImages.onBoardingOrbitAvatar2,
                size: av2Size,
                borderWidth: 2.5,
                glowRadius: 16.0,
                glowOpacity: 0.4,
              ),
            ),

            // 5. Orbiting Avatar 3 (~9 o'clock)
            Transform.translate(
              offset: const Offset(av3Dx, av3Dy),
              child: _buildCircularAvatar(
                imagePath: UImages.onBoardingOrbitAvatar3,
                size: av3Size,
                borderWidth: 2.0,
                glowRadius: 12.0,
                glowOpacity: 0.4,
              ),
            ),

            // 6. Orbiting Avatar 4 (~4–5 o'clock)
            Transform.translate(
              offset: const Offset(av4Dx, av4Dy),
              child: _buildCircularAvatar(
                imagePath: UImages.onBoardingOrbitAvatar4,
                size: av4Size,
                borderWidth: 2.2,
                glowRadius: 14.0,
                glowOpacity: 0.4,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCircularAvatar({
    required String imagePath,
    required double size,
    double borderWidth = 2.0,
    double glowRadius = 12.0,
    double glowOpacity = 0.4,
  }) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: UColors.brightSun,
          width: borderWidth,
        ),
        boxShadow: [
          BoxShadow(
            color: UColors.brightSun.withValues(alpha: glowOpacity),
            blurRadius: glowRadius,
            spreadRadius: 1.5,
          ),
        ],
      ),
      child: ClipOval(
        child: Image.asset(
          imagePath,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: UColors.surface,
              child: const Icon(Icons.person, color: UColors.textMuted),
            );
          },
        ),
      ),
    );
  }
}

typedef OrbitHero = UOrbitHero;

/// Custom painter for the radar web background (concentric dashed circles + radiating lines + texture dots)
class OrbitWebPainter extends CustomPainter {
  const OrbitWebPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    final linePaint = Paint()
      ..color = UColors.steelBlue.withValues(alpha: 0.35)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    final dashPaint = Paint()
      ..color = UColors.dustyBlue.withValues(alpha: 0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    final dotPaint = Paint()
      ..color = UColors.brightSun.withValues(alpha: 0.6)
      ..style = PaintingStyle.fill;

    // Draw 3 Concentric Dashed Circles
    const radii = [85.0, 140.0, 190.0];
    for (final r in radii) {
      _drawDashedCircle(canvas, center, r, dashPaint);
    }

    // Draw 8 Radiating Lines
    const lineCount = 8;
    for (int i = 0; i < lineCount; i++) {
      final angle = (i * 2 * pi) / lineCount;
      final start = Offset(
        center.dx + 40.0 * cos(angle),
        center.dy + 40.0 * sin(angle),
      );
      final end = Offset(
        center.dx + 195.0 * cos(angle),
        center.dy + 195.0 * sin(angle),
      );
      canvas.drawLine(start, end, linePaint);
    }

    // Draw Small Scattered Texture Dots
    final dotAngles = [0.35, 1.2, 2.1, 3.4, 4.2, 5.5];
    const dotDistances = [115.0, 165.0, 95.0, 180.0, 130.0, 175.0];

    for (int i = 0; i < dotAngles.length; i++) {
      final angle = dotAngles[i];
      final dist = dotDistances[i];
      final dotOffset = Offset(
        center.dx + dist * cos(angle),
        center.dy + dist * sin(angle),
      );
      canvas.drawCircle(dotOffset, 2.5, dotPaint);
    }
  }

  void _drawDashedCircle(Canvas canvas, Offset center, double radius, Paint paint) {
    const dashWidth = 6.0;
    const dashSpace = 4.0;
    final circumference = 2 * pi * radius;
    final count = (circumference / (dashWidth + dashSpace)).floor();

    for (int i = 0; i < count; i++) {
      final startAngle = (i * 2 * pi) / count;
      final sweepAngle = (dashWidth / circumference) * 2 * pi;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant OrbitWebPainter oldDelegate) => false;
}
