import 'package:flutter/material.dart';
import 'package:foodie_admin/core/utils/format_utils.dart';

class YAxisPainter extends CustomPainter {
  final double step;
  final Color textColor;

  YAxisPainter({
    required this.step,
    required this.textColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const gridLines = 4;
    final chartHeight = size.height - 30; // keep same baseline room as line chart

    for (int i = 0; i <= gridLines; i++) {
        final y = chartHeight - (i / gridLines) * chartHeight;
        
        final value = step * i;
        final tp = TextPainter(
            text: TextSpan(
                text: formatNumber(value.toDouble()),
                style: TextStyle(color: textColor, fontSize: 10, fontWeight: FontWeight.w500),
            ),
            textDirection: TextDirection.ltr,
        )..layout();
        
        // draw aligned to the right edge with a small margin
        tp.paint(canvas, Offset(size.width - tp.width - 4, y - 14));
    }
  }

  @override
  bool shouldRepaint(covariant YAxisPainter oldDelegate) {
    return oldDelegate.step != step || oldDelegate.textColor != textColor;
  }
}
