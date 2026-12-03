import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

class IncompleteCirclePainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double sweepAngleDegrees;
  final double startAngleDegrees;

  IncompleteCirclePainter({
    required this.color,
    required this.strokeWidth,
    required this.sweepAngleDegrees,
    required this.startAngleDegrees,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round; 

    // Center the arc within the CustomPaint widget
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (math.min(size.width, size.height) - strokeWidth) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    // Convert degrees to radians
    final startAngle = startAngleDegrees * (math.pi / 180);
    final sweepAngle = sweepAngleDegrees * (math.pi / 180);

    canvas.drawArc(
      rect,
      startAngle,
      sweepAngle,
      false, // false ensures it draws a stroke rather than a pie slice
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant IncompleteCirclePainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.sweepAngleDegrees != sweepAngleDegrees ||
        oldDelegate.startAngleDegrees != startAngleDegrees;
  }
}