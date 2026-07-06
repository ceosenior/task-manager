import 'package:flutter/material.dart';
import 'dart:math' as math;

class AppSearchIcon extends StatelessWidget {
  const AppSearchIcon({
    super.key,
    this.size = 20,
    this.color,
    this.strokeWidth = 1.75,
  });

  final double size;
  final Color? color;
  final double strokeWidth;

  @override
  Widget build(BuildContext context) {
    final iconColor = color ?? Theme.of(context).iconTheme.color ?? Colors.grey;

    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _SearchIconPainter(
          color: iconColor,
          strokeWidth: strokeWidth,
        ),
      ),
    );
  }
}

class _SearchIconPainter extends CustomPainter {
  const _SearchIconPainter({
    required this.color,
    required this.strokeWidth,
  });

  final Color color;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final lensRadius = size.width * 0.34;
    final lensCenter = Offset(size.width * 0.42, size.height * 0.42);

    canvas.drawCircle(lensCenter, lensRadius, paint);

    final handleStart = Offset(
      lensCenter.dx + lensRadius * math.cos(math.pi / 4),
      lensCenter.dy + lensRadius * math.sin(math.pi / 4),
    );
    final handleEnd = Offset(size.width * 0.88, size.height * 0.88);

    canvas.drawLine(handleStart, handleEnd, paint);
  }

  @override
  bool shouldRepaint(covariant _SearchIconPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
