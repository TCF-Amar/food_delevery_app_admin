import 'package:flutter/material.dart';
import 'package:foodie_admin/core/widgets/app_container.dart';

class LineChartCustom extends StatelessWidget {
  const LineChartCustom({super.key});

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
