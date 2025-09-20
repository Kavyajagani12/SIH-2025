import 'package:flutter/material.dart';
import 'dart:math';

class NeerGaugeLogo extends StatelessWidget {
  final double size;
  final bool showText;
  final double? textSize;

  const NeerGaugeLogo({
    super.key,
    this.size = 60,
    this.showText = true,
    this.textSize,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Water drop icon with gauge
        SizedBox(
          width: size,
          height: size,
          child: CustomPaint(
            painter: NeerGaugeLogoPainter(),
          ),
        ),
        if (showText) ...[
          const SizedBox(height: 12),
          Text(
            'NeerGauge',
            style: TextStyle(
              fontSize: textSize ?? (size * 0.4),
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1976D2),
            ),
          ),
        ],
      ],
    );
  }
}

class NeerGaugeLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final strokePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..color = const Color(0xFF1976D2);

    // Main water drop shape
    final dropPath = Path();
    dropPath.moveTo(size.width * 0.5, size.height * 0.1);
    dropPath.quadraticBezierTo(size.width * 0.2, size.height * 0.3, size.width * 0.3, size.height * 0.6);
    dropPath.quadraticBezierTo(size.width * 0.4, size.height * 0.8, size.width * 0.5, size.height * 0.9);
    dropPath.quadraticBezierTo(size.width * 0.6, size.height * 0.8, size.width * 0.7, size.height * 0.6);
    dropPath.quadraticBezierTo(size.width * 0.8, size.height * 0.3, size.width * 0.5, size.height * 0.1);
    dropPath.close();

    // Gradient effect for the main drop
    paint.color = const Color(0xFF4FC3F7);
    canvas.drawPath(dropPath, paint);

    // Small droplet at the top
    paint.color = const Color(0xFF81D4FA);
    canvas.drawCircle(Offset(size.width * 0.5, size.height * 0.25), size.width * 0.08, paint);

    // Gauge/dial in the middle
    final gaugeCenter = Offset(size.width * 0.5, size.height * 0.5);
    final gaugeRadius = size.width * 0.12;

    // Gauge background
    paint.color = Colors.white;
    canvas.drawCircle(gaugeCenter, gaugeRadius, paint);

    // Gauge border
    strokePaint.color = const Color(0xFF1976D2);
    strokePaint.strokeWidth = 1.5;
    canvas.drawCircle(gaugeCenter, gaugeRadius, strokePaint);

    // Gauge markings
    strokePaint.strokeWidth = 1;
    for (int i = 0; i < 8; i++) {
      final angle = (i * 45) * (3.14159 / 180);
      final startRadius = gaugeRadius * 0.7;
      final endRadius = gaugeRadius * 0.9;

      final startX = gaugeCenter.dx + startRadius * cos(angle);
      final startY = gaugeCenter.dy + startRadius * sin(angle);
      final endX = gaugeCenter.dx + endRadius * cos(angle);
      final endY = gaugeCenter.dy + endRadius * sin(angle);

      canvas.drawLine(Offset(startX, startY), Offset(endX, endY), strokePaint);
    }

    // Gauge needle
    strokePaint.strokeWidth = 2;
    strokePaint.color = const Color(0xFF1976D2);
    final needleAngle = 45 * (3.14159 / 180); // Pointing up-right
    final needleLength = gaugeRadius * 0.6;
    final needleEndX = gaugeCenter.dx + needleLength * cos(needleAngle);
    final needleEndY = gaugeCenter.dy + needleLength * sin(needleAngle);
    canvas.drawLine(gaugeCenter, Offset(needleEndX, needleEndY), strokePaint);

    // Waves at the bottom
    paint.color = const Color(0xFF2196F3);
    final wave1 = Path();
    wave1.moveTo(size.width * 0.2, size.height * 0.7);
    wave1.quadraticBezierTo(size.width * 0.35, size.height * 0.65, size.width * 0.5, size.height * 0.7);
    wave1.quadraticBezierTo(size.width * 0.65, size.height * 0.75, size.width * 0.8, size.height * 0.7);
    canvas.drawPath(wave1, paint);

    paint.color = const Color(0xFF1976D2);
    final wave2 = Path();
    wave2.moveTo(size.width * 0.1, size.height * 0.85);
    wave2.quadraticBezierTo(size.width * 0.3, size.height * 0.8, size.width * 0.5, size.height * 0.85);
    wave2.quadraticBezierTo(size.width * 0.7, size.height * 0.9, size.width * 0.9, size.height * 0.85);
    canvas.drawPath(wave2, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

