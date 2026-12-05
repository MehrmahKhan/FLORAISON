import 'dart:math' as math;

import 'package:flutter/material.dart';

// Draws the simple leaf sprig used across the app.
class SprigPainter extends CustomPainter {
  final Color stemColor;
  final Color leafColor;
  final Color leafColorAlt;
  final bool showSpots; // brown spots and a dashed ring, for the health screen

  const SprigPainter({
    required this.stemColor,
    required this.leafColor,
    required this.leafColorAlt,
    this.showSpots = false,
  });

  @override
  void paint(Canvas canvas, Size size) {
    double w = size.width;
    double h = size.height;
    double centerX = w / 2;

    Paint stemPaint = Paint();
    stemPaint.color = stemColor;
    stemPaint.strokeWidth = math.max(1.5, w * 0.035);
    stemPaint.strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(centerX, h), Offset(centerX, h * 0.22), stemPaint);

    Paint leafA = Paint();
    leafA.color = leafColor;
    Paint leafB = Paint();
    leafB.color = leafColorAlt;

    double s = math.min(w, h);
    _drawLeaf(canvas, Offset(centerX, h * 0.26), -55, s * 0.40, s * 0.13, leafA);
    _drawLeaf(canvas, Offset(centerX, h * 0.46), -148, s * 0.38, s * 0.13, leafB);
    _drawLeaf(canvas, Offset(centerX, h * 0.64), -32, s * 0.36, s * 0.12, leafA);
    _drawLeaf(canvas, Offset(centerX, h * 0.82), -150, s * 0.30, s * 0.11, leafB);

    if (showSpots) {
      _drawSpots(canvas, Offset(centerX, h * 0.26), s);
    }
  }

  void _drawLeaf(Canvas canvas, Offset base, double angleDegrees, double length,
      double width, Paint paint) {
    canvas.save();
    canvas.translate(base.dx, base.dy);
    canvas.rotate(angleDegrees * math.pi / 180);

    Path path = Path();
    path.moveTo(0, 0);
    path.quadraticBezierTo(length * 0.45, -width, length, 0);
    path.quadraticBezierTo(length * 0.45, width, 0, 0);
    path.close();
    canvas.drawPath(path, paint);

    canvas.restore();
  }

  void _drawSpots(Canvas canvas, Offset leafBase, double s) {
    // Spots sit on the top leaf, which points up and to the right.
    double angle = -55 * math.pi / 180;
    double distance = s * 0.24;
    Offset spotCenter = Offset(
      leafBase.dx + math.cos(angle) * distance,
      leafBase.dy + math.sin(angle) * distance,
    );

    Paint spotPaint = Paint();
    spotPaint.color = const Color(0xFF8A5A2E);
    canvas.drawCircle(spotCenter.translate(0, -s * 0.01), s * 0.022, spotPaint);
    canvas.drawCircle(spotCenter.translate(-s * 0.04, s * 0.03), s * 0.015, spotPaint);
    canvas.drawCircle(spotCenter.translate(s * 0.035, s * 0.03), s * 0.012, spotPaint);

    // Dashed ring around the spots.
    Paint ringPaint = Paint();
    ringPaint.color = const Color(0xFFF08A6E);
    ringPaint.style = PaintingStyle.stroke;
    ringPaint.strokeWidth = math.max(1.5, s * 0.012);

    double radius = s * 0.1;
    Rect ringRect = Rect.fromCircle(center: spotCenter, radius: radius);
    int dashCount = 14;
    double step = 2 * math.pi / dashCount;
    for (int i = 0; i < dashCount; i++) {
      double start = i * step;
      canvas.drawArc(ringRect, start, step * 0.55, false, ringPaint);
    }
  }

  @override
  bool shouldRepaint(covariant SprigPainter oldDelegate) {
    return oldDelegate.stemColor != stemColor ||
        oldDelegate.leafColor != leafColor ||
        oldDelegate.leafColorAlt != leafColorAlt ||
        oldDelegate.showSpots != showSpots;
  }
}

// Ready made sprig widget so screens do not repeat the CustomPaint setup.
class PlantSprig extends StatelessWidget {
  final double width;
  final double height;
  final Color stemColor;
  final Color leafColor;
  final Color leafColorAlt;
  final bool showSpots;

  const PlantSprig({
    super.key,
    required this.width,
    required this.height,
    required this.stemColor,
    required this.leafColor,
    required this.leafColorAlt,
    this.showSpots = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: CustomPaint(
        painter: SprigPainter(
          stemColor: stemColor,
          leafColor: leafColor,
          leafColorAlt: leafColorAlt,
          showSpots: showSpots,
        ),
      ),
    );
  }
}
