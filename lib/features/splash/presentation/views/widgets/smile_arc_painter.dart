import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';

class SmileArcPainter extends CustomPainter {
  final double progress;
  final Color color;
  final double strokeWidth;

  SmileArcPainter({
    required this.progress,
    required this.color,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0) return;

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final rect = Rect.fromLTWH(
      0,
      -size.height,
      size.width,
      size.height * 2,
    );

    const startAngle = math.pi * 0.15;
    const sweepAngle = math.pi * 0.70;

    canvas.drawArc(
      rect,
      startAngle,
      sweepAngle * progress,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant SmileArcPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}