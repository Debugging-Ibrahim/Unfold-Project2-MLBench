import 'dart:math';
import 'package:flutter/material.dart';
import '../../../utils/constants/colors.dart';

/// UGoogleLogoWidget: Draws the official 4-color Google "G" mark
class UGoogleLogoWidget extends StatelessWidget {
  const UGoogleLogoWidget({
    super.key,
    this.size = 24.0,
  });

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _UGoogleLogoPainter(),
      ),
    );
  }
}

typedef GoogleLogoWidget = UGoogleLogoWidget;

class _UGoogleLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    final strokeWidth = radius * 0.42;

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.butt;

    final rect = Rect.fromCircle(center: center, radius: radius - strokeWidth / 2);

    // 1. Red Segment (Top)
    paint.color = UColors.googleRed;
    canvas.drawArc(rect, -45 * pi / 180, -145 * pi / 180, false, paint);

    // 2. Yellow Segment (Bottom-Left)
    paint.color = UColors.googleYellow;
    canvas.drawArc(rect, -190 * pi / 180, -60 * pi / 180, false, paint);

    // 3. Green Segment (Bottom)
    paint.color = UColors.googleGreen;
    canvas.drawArc(rect, -250 * pi / 180, -85 * pi / 180, false, paint);

    // 4. Blue Segment (Right & Center bar)
    paint.color = UColors.googleBlue;
    canvas.drawArc(rect, -335 * pi / 180, -40 * pi / 180, false, paint);

    // Blue horizontal bar in the middle
    final barPaint = Paint()
      ..color = UColors.googleBlue
      ..style = PaintingStyle.fill;

    final barRect = Rect.fromLTWH(
      center.dx - radius * 0.05,
      center.dy - strokeWidth / 2,
      radius * 1.05,
      strokeWidth,
    );
    canvas.drawRect(barRect, barPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
