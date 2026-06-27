import 'package:flutter/material.dart';

class MarkerPainter extends CustomPainter {
  final String label;
  final Color color;

  MarkerPainter(
      {required this.label, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();

    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    final rRect = RRect.fromRectAndRadius(rect, Radius.circular(10));

    paint.color = color;
    canvas.drawRRect(rRect, paint);

    canvas.drawCircle(Offset(20, size.height), 10, paint);

    final textPainter = TextPainter(
        text: TextSpan(
          text: label,
          style: TextStyle(
            fontSize: 35,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        maxLines: 2,
        textDirection: TextDirection.rtl);

    textPainter.layout(minWidth: 0, maxWidth: size.width - 50);
    textPainter.paint(
        canvas, Offset(40, size.height / 2 - textPainter.size.height / 2));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
