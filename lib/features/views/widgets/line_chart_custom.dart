import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:foodie_admin/features/views/widgets/y_axis_painter.dart';
import 'package:foodie_admin/core/theme/theme_extension.dart';
import 'package:foodie_admin/core/utils/scale_utils.dart';
import 'package:foodie_admin/features/home/domain/entities/revenue_data.dart';
import 'package:foodie_admin/features/views/widgets/line_chart_painter.dart';

class LineChartCustom extends StatefulWidget {
  final List<RevenueData> data;
  final Duration? duration;
  const LineChartCustom({super.key, required this.data, this.duration});

  @override
  State<LineChartCustom> createState() => _LineChartCustomState();
}

class _LineChartCustomState extends State<LineChartCustom>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  double? _touchX;
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration ?? const Duration(seconds: 2),
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutQuart,
    );
    _controller.forward();
  }

  @override
  void didUpdateWidget(covariant LineChartCustom oldWidget) {
    super.didUpdateWidget(oldWidget);
    _controller.forward(from: 0); // re-animate on data change
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.data.isEmpty) return const SizedBox.shrink();

    return LayoutBuilder(
      builder: (context, constraints) {
        final double maxVal = widget.data
            .map((e) => e.value)
            .reduce((a, b) => a > b ? a : b);
        final double step = calculateChartScale(maxVal).step;

        const double yAxisWidth = 36.0;
        final chartWidth = math.max(
          constraints.maxWidth - yAxisWidth,
          widget.data.length * 45.0,
        );

        return SizedBox(
          height: 200,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                width: yAxisWidth,
                child: CustomPaint(
                  painter: YAxisPainter(
                    step: step,
                    textColor: context.colors.textSecondary,
                  ),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: GestureDetector(
                    onTapDown: (details) =>
                        setState(() => _touchX = details.localPosition.dx),
                    onTapUp: (_) =>
                        Future.delayed(const Duration(seconds: 2), () {
                          if (mounted) setState(() => _touchX = null);
                        }),
                    onLongPressStart: (details) =>
                        setState(() => _touchX = details.localPosition.dx),
                    onLongPressMoveUpdate: (details) =>
                        setState(() => _touchX = details.localPosition.dx),
                    onLongPressEnd: (_) => setState(() => _touchX = null),
                    onPanCancel: () => setState(() => _touchX = null),
                    child: AnimatedBuilder(
                      animation: _animation,
                      builder: (_, __) {
                        return CustomPaint(
                          size: Size(chartWidth, 200),
                          painter: LineChartPainter(
                            data: widget.data,
                            animationValue: _animation.value,
                            maxValue: maxVal,
                            step: step,
                            lineColor: context.colors.primary,
                            textColor: context.colors.textSecondary,
                            gridColor: context.colors.divider,
                            touchX: _touchX,
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
