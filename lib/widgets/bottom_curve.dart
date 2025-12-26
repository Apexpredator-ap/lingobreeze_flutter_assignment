import 'dart:math' as math;
import 'package:flutter/material.dart';

class BottomCurvePainter extends CustomPainter {
  final Color color;
  BottomCurvePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    const double notchRadius = 46;
    final double centerX = size.width / 2;

    final double baseY = size.height * 0.62;
    final double hillPeakY = size.height * 0.48;
    final double notchCenterY = hillPeakY + 6;

    final path = Path();

    // Bottom-left
    path.moveTo(0, size.height);
    path.lineTo(0, baseY);

    // 🌊 Left hill curve
    path.quadraticBezierTo(
      size.width * 0.25,
      hillPeakY,
      centerX - notchRadius,
      notchCenterY,
    );

    // 🔥 Sharp circular notch
    path.arcTo(
      Rect.fromCircle(
        center: Offset(centerX, notchCenterY),
        radius: notchRadius,
      ),
      math.pi,
      -math.pi,
      false,
    );

    // 🌊 Right hill curve
    path.quadraticBezierTo(
      size.width * 0.75,
      hillPeakY,
      size.width,
      baseY,
    );

    // Bottom-right
    path.lineTo(size.width, size.height);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
