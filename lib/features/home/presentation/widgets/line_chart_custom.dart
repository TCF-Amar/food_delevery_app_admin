import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:foodie_admin/core/theme/theme_extension.dart';

class LineChartCustom extends StatelessWidget {
  final List<FlSpot> spots;
  final String title;
  final String yLabel;
  final String xLabel;

  const LineChartCustom({
    super.key,
    required this.spots,
    required this.title,
    required this.yLabel,
    required this.xLabel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<AppThemeExtension>()!;

    // Determine min and max values for Y-axis
    final yValues = spots.map((spot) => spot.y).toList();
    final minY = yValues.reduce((a, b) => a < b ? a : b);
    final maxY = yValues.reduce((a, b) => a > b ? a : b);
    final range = maxY - minY;
    final yMinAdjusted = minY - (range * 0.1);
    final yMaxAdjusted = maxY + (range * 0.1);

    return AppContainer(
      height: 200,
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            title,
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: colors.textPrimary,
          ),
          const SizedBox(height: 16),
          Expanded(
            child: LineChart(
              LineChartData(
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: true,
                  getDrawingHorizontalLine: (value) {
                    return FlLine(
                      color: colors.textSecondary.withOpacity(0.1),
                      strokeWidth: 1,
                    );
                  },
                  getDrawingVerticalLine: (value) {
                    return FlLine(
                      color: colors.textSecondary.withOpacity(0.1),
                      strokeWidth: 1,
                    );
                  },
                ),
                titlesData: FlTitlesData(
                  show: true,
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 30,
                      getTitlesWidget: (value, meta) {
                        // Assuming x-values are 1-based indices for simplicity
                        // Adjust if your x-values represent actual dates/times
                        final index = value.toInt();
                        if (index < 1 || index > spots.length) {
                          return const SizedBox.shrink();
                        }
                        return Padding(
                          padding: const EdgeInsets.only(top: 8.0),
                          child: AppText(
                            index.toString(),
                            fontSize: 12,
                            color: colors.textSecondary,
                          ),
                        );
                      },
                    ),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 40,
                      getTitlesWidget: (value, meta) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 8.0),
                          child: AppText(
                            value.toStringAsFixed(0),
                            fontSize: 12,
                            color: colors.textSecondary,
                          ),
                        );
                      },
                    ),
                  ),
                ),
                borderData: FlBorderData(
                  show: true,
                  border: Border(
                    bottom: BorderSide(
                      color: colors.textSecondary.withOpacity(0.2),
                      width: 1,
                    ),
                    left: BorderSide(
                      color: colors.textSecondary.withOpacity(0.2),
                      width: 1,
                    ),
                  ),
                ),
                minX: 1,
                maxX: spots.length.toDouble(),
                minY: yMinAdjusted,
                maxY: yMaxAdjusted,
                lineBarsData: [
                  LineChartBarData(
                    spots: spots,
                    isCurved: true,
                    color: colors.primary,
                    barWidth: 3,
                    isStrokeCapRound: true,
                    dotData: FlDotData(
                      show: true,
                      getDotPainter: (spot, percent, barData, index) {
                        return FlDotPainter.circle(
                          radius: 4,
                          color: colors.primary,
                          strokeWidth: 2,
                          strokeColor: Colors.white,
                        );
                      },
                    ),
                    belowBarData: BarAreaData(
                      show: true,
                      color: colors.primary.withOpacity(0.1),
                    ),
                  ),
                ],
                lineTouchData: LineTouchData(
                  enabled: true,
                  touchTooltipData: LineTouchTooltipData(
                    tooltipBgColor: colors.surface,
                    tooltipBorderColor: colors.primary,
                    tooltipBorderWidth: 1,
                    getTooltipItems: (touchedSpots) {
                      return touchedSpots.map((touchedSpot) {
                        return LineTooltipItem(
                          '${touchedSpot.x.toInt()}, ${touchedSpot.y.toStringAsFixed(1)}',
                          TextStyle(
                            color: colors.textPrimary,
                            fontWeight: FontWeight.bold,
                          ),
                        );
                      }).toList();
                    },
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: AppText(
              xLabel,
              fontSize: 12,
              color: colors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

// import 'package:flutter/material.dart';

// class LineChartCustom extends StatelessWidget {
//   const LineChartCustom({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return AppContainer(
//       height: 200,
//       width: double.infinity,
//       // color: Colors.blueGrey.withOpacity(0.1),
//       child: Container(
//         constraints: const BoxConstraints.expand(),
//         child: Column(children: [const Text("Line Chart Placeholder")]),
//       ),
//     );
//   }
// }
