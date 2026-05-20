class RevenueData {
  final String label;
  final double value;
  final bool isFuture;

  RevenueData({
    required this.label,
    required this.value,
    this.isFuture = false,
  });
}

