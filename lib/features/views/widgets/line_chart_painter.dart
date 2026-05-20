import 'package:flutter/material.dart';
import 'package:foodie_admin/core/utils/format_utils.dart';
import 'package:foodie_admin/features/home/domain/entities/revenue_data.dart';

class LineChartPainter extends CustomPainter {
  final List<RevenueData> data;
  final double animationValue;
  final double maxValue;
  final double step;
  final Color lineColor;
  final Color textColor;
  final Color gridColor;
  final double? touchX;

  LineChartPainter({
    required this.data,
    required this.animationValue,
    required this.maxValue,
    required this.step,
    required this.lineColor,
    required this.textColor,
    required this.gridColor,
    this.touchX,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty) return;

    const gridLines = 4;
    final chartHeight = size.height - 30; // leave room at bottom for x labels
    final chartWidth = size.width;
    const horizontalPadding = 16.0;

    // Paints
    final gridPaint = Paint()
      ..color = gridColor
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    final linePaint = Paint()
      ..color = lineColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // 1. Draw Grid Lines
    for (int i = 0; i <= gridLines; i++) {
        final y = chartHeight - (i / gridLines) * chartHeight;
        canvas.drawLine(Offset(0, y), Offset(chartWidth, y), gridPaint);
    }

    // 2. Compute Points for the Line
    final double gridMax = step * gridLines; 
    final double displayMax = gridMax == 0 ? 1 : gridMax; 

    final points = <Offset>[];
    for (int i = 0; i < data.length; i++) {
        final double x = horizontalPadding + ((chartWidth - horizontalPadding * 2) / (data.length > 1 ? data.length - 1 : 1)) * i;
        final barHeight = (data[i].value / displayMax) * chartHeight;
        final y = chartHeight - barHeight;
        points.add(Offset(x, y));
    }

    // 3. Draw X-Axis Labels
    for (int i = 0; i < data.length; i++) {
        final label = data[i].label; // e.g. "Mon"
        // Faded text for future data
        final textColorValue = data[i].isFuture ? textColor.withOpacity(0.4) : textColor;
        final tp = TextPainter(
            text: TextSpan(text: label, style: TextStyle(color: textColorValue, fontSize: 11, fontWeight: FontWeight.w600)),
            textDirection: TextDirection.ltr,
        )..layout();
        
        tp.paint(canvas, Offset(points[i].dx - (tp.width / 2), size.height - 18));
    }

    // Filter points to exclude future items from line connecting
    final pathPoints = <Offset>[];
    for (int i = 0; i < points.length; i++) {
        if (!data[i].isFuture) {
            pathPoints.add(points[i]);
        } else {
            break; // Stop line at the current time threshold
        }
    }

    // 4. Create Spline Path
    final path = Path();
    if (pathPoints.isNotEmpty) {
        path.moveTo(pathPoints.first.dx, pathPoints.first.dy);
        // Special case: if only 1 data point is present right now, draw a line segment to itself or point
        if (pathPoints.length == 1) {
             final p0 = pathPoints.first;
             path.lineTo(p0.dx + 2, p0.dy);
        } else {
             for (int i = 0; i < pathPoints.length - 1; i++) {
                 final p0 = pathPoints[i];
                 final p1 = pathPoints[i + 1];
                 
                 final controlPoint1 = Offset(p0.dx + (p1.dx - p0.dx) / 2, p0.dy);
                 final controlPoint2 = Offset(p0.dx + (p1.dx - p0.dx) / 2, p1.dy);
                 
                 path.cubicTo(
                     controlPoint1.dx, controlPoint1.dy,
                     controlPoint2.dx, controlPoint2.dy,
                     p1.dx, p1.dy,
                 );
             }
        }
    }

    // 5. Draw Animated Line + Gradient Fill
    final pathMetrics = path.computeMetrics().toList();
    if (pathMetrics.isNotEmpty) {
        final metric = pathMetrics.first;
        final currentLength = metric.length * animationValue;
        final animatedPath = metric.extractPath(0, currentLength);
        
        // gradient fill
        if (currentLength > 0) {
            final tangent = metric.getTangentForOffset(currentLength);
            if (tangent != null) {
                final currentPoint = tangent.position;
                final gradientPath = Path.from(animatedPath)
                    ..lineTo(currentPoint.dx, chartHeight)
                    ..lineTo(pathPoints.first.dx, chartHeight)
                    ..close();

                final gradient = LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                        lineColor.withOpacity(0.3),
                        lineColor.withOpacity(0.0),
                    ],
                ).createShader(Rect.fromLTWH(0, 0, chartWidth, chartHeight));
                
                canvas.drawPath(gradientPath, Paint()..shader = gradient);
            }
        }
        
        // draw the solid line
        canvas.drawPath(animatedPath, linePaint);

        // glowing dot at the end of the line
        if (currentLength > 0 && animationValue > 0.05) {
            final tangent = metric.getTangentForOffset(currentLength);
            if (tangent != null) {
                canvas.drawCircle(
                    tangent.position, 
                    8, 
                    Paint()..color = lineColor.withOpacity(0.3)..style = PaintingStyle.fill
                );
                canvas.drawCircle(
                    tangent.position, 
                    4, 
                    Paint()..color = lineColor..style = PaintingStyle.fill
                );
            }
        }
    }

    // 6. Draw Interactive Tooltip & Vertical Line if touchX is not null
    if (touchX != null && pathPoints.isNotEmpty && animationValue > 0.9) {
        int closestIndex = 0;
        double minDistance = double.infinity;
        for (int i = 0; i < pathPoints.length; i++) {
            final dist = (pathPoints[i].dx - touchX!).abs();
            if (dist < minDistance) {
                minDistance = dist;
                closestIndex = i;
            }
        }

        final closestPoint = pathPoints[closestIndex];
        final closestData = data[closestIndex];

        // Vertical line
        final touchLinePaint = Paint()
            ..color = lineColor.withOpacity(0.4)
            ..strokeWidth = 1.5
            ..style = PaintingStyle.stroke;
            
        canvas.drawLine(
            Offset(closestPoint.dx, 0), 
            Offset(closestPoint.dx, chartHeight), 
            touchLinePaint
        );

        // Dot on line
        canvas.drawCircle(
            closestPoint, 
            8, 
            Paint()..color = lineColor.withOpacity(0.4)..style = PaintingStyle.fill
        );
        canvas.drawCircle(
            closestPoint, 
            4, 
            Paint()..color = lineColor..style = PaintingStyle.fill
        );

        // Tooltip text
        final valueText = formatNumber(closestData.value);
        final labelText = closestData.label;
        
        final tooltipSpan = TextSpan(
            children: [
                TextSpan(text: '$labelText\n', style: TextStyle(color: Colors.white70, fontSize: 10)),
                TextSpan(text: valueText, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
            ]
        );
        final tpTooltip = TextPainter(
            text: tooltipSpan,
            textAlign: TextAlign.center,
            textDirection: TextDirection.ltr,
        )..layout();

        // Tooltip background
        final tooltipRect = Rect.fromCenter(
            center: Offset(closestPoint.dx, closestPoint.dy - 32),
            width: tpTooltip.width + 16,
            height: tpTooltip.height + 12,
        );

        // Keep inside bounds
        double dxOffset = 0;
        if (tooltipRect.left < 0) dxOffset = -tooltipRect.left + 4;
        if (tooltipRect.right > chartWidth) dxOffset = chartWidth - tooltipRect.right - 4;
        
        final safeRect = tooltipRect.shift(Offset(dxOffset, 0));
        
        canvas.drawRRect(
            RRect.fromRectAndRadius(safeRect, const Radius.circular(6)),
            Paint()..color = Colors.black87..style = PaintingStyle.fill
        );

        tpTooltip.paint(canvas, Offset(safeRect.center.dx - (tpTooltip.width / 2), safeRect.center.dy - (tpTooltip.height / 2)));
    }
  }

  @override
  bool shouldRepaint(covariant LineChartPainter oldDelegate) {
    return oldDelegate.data != data ||
        oldDelegate.animationValue != animationValue ||
        oldDelegate.maxValue != maxValue ||
        oldDelegate.lineColor != lineColor ||
        oldDelegate.touchX != touchX;
  }
}
