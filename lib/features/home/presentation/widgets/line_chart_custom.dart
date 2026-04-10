import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:foodie_admin/core/widgets/index.dart';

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
    return AppContainer(
      height: 200,
      width: double.infinity,
      // color: Colors.blueGrey.withOpacity(0.1),
      child: Container(
        constraints: const BoxConstraints.expand(),
        child: Column(children: [const Text("Line Chart Placeholder")]),
      ),
    );
  }
}
