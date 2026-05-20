import 'dart:math';

class ChartScale {
  final double max;
  final double step;

  ChartScale(this.max, this.step);
}

ChartScale calculateChartScale(double rawMax) {
  const gridLines = 4;

  if (rawMax == 0) return ChartScale(100, 25);

  final niceMax = niceNumber(rawMax);
  final step = niceNumber(niceMax / gridLines);

  return ChartScale(step * gridLines, step);
}

double niceNumber(double value) {
  final exponent = (log(value) / ln10).floor();
  final fraction = value / pow(10, exponent);

  if (fraction <= 1) return (1 * pow(10, exponent)).toDouble();
  if (fraction <= 2) return (2 * pow(10, exponent)).toDouble();
  if (fraction <= 5) return (5 * pow(10, exponent)).toDouble();
  return (10 * pow(10, exponent)).toDouble();
}
