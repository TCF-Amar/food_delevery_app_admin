import 'package:foodie_admin/features/home/domain/entities/revenue_data.dart';

class MockRevenueRepository {
  final List<RevenueData> todayData = [
    RevenueData(label: '9 AM', value: 100),
    RevenueData(label: '10 AM', value: 150),
    RevenueData(label: '11 AM', value: 250),
    RevenueData(label: '12 PM', value: 300),
    RevenueData(label: '1 PM', value: 0, isFuture: DateTime.now().hour < 13),
    RevenueData(label: '2 PM', value: 0, isFuture: DateTime.now().hour < 14),
    RevenueData(label: '3 PM', value: 0, isFuture: DateTime.now().hour < 15),
    RevenueData(label: '4 PM', value: 0, isFuture: DateTime.now().hour < 16),
    RevenueData(label: '5 PM', value: 0, isFuture: DateTime.now().hour < 17),
    RevenueData(label: '6 PM', value: 0, isFuture: DateTime.now().hour < 18),
    RevenueData(label: '7 PM', value: 0, isFuture: DateTime.now().hour < 19),
    RevenueData(label: '8 PM', value: 0, isFuture: DateTime.now().hour < 20),
  ];

  double get todayTotal => todayData.fold(0, (sum, data) => sum + data.value);

  final List<RevenueData> weeklyData = [
    RevenueData(label: 'Mon', value: 100),
    RevenueData(label: 'Tue', value: 150),
    RevenueData(label: 'Wed', value: 250),
    RevenueData(label: 'Thu', value: 300),
    RevenueData(label: 'Fri', value: 0, isFuture: DateTime.now().weekday < 5),
    RevenueData(label: 'Sat', value: 0, isFuture: DateTime.now().weekday < 6),
    RevenueData(label: 'Sun', value: 0, isFuture: DateTime.now().weekday < 7),
  ];

  double get weeklyTotal => weeklyData.fold(0, (sum, data) => sum + data.value);

  final List<RevenueData> monthlyData = [
    RevenueData(label: 'Jan', value: 100),
    RevenueData(label: 'Feb', value: 150),
    RevenueData(label: 'Mar', value: 250),
    RevenueData(label: 'Apr', value: 300),
    RevenueData(label: 'May', value: 0, isFuture: DateTime.now().month < 5),
    RevenueData(label: 'Jun', value: 0, isFuture: DateTime.now().month < 6),
    RevenueData(label: 'Jul', value: 0, isFuture: DateTime.now().month < 7),
    RevenueData(label: 'Aug', value: 0, isFuture: DateTime.now().month < 8),
    RevenueData(label: 'Sep', value: 0, isFuture: DateTime.now().month < 9),
    RevenueData(label: 'Oct', value: 0, isFuture: DateTime.now().month < 10),
    RevenueData(label: 'Nov', value: 0, isFuture: DateTime.now().month < 11),
    RevenueData(label: 'Dec', value: 0, isFuture: DateTime.now().month < 12),
  ];

  double get monthlyTotal =>
      monthlyData.fold(0, (sum, data) => sum + data.value);

  final List<RevenueData> yearlyData = [
    RevenueData(label: '2022', value: 100),
    RevenueData(label: '2023', value: 150),
    RevenueData(label: '2024', value: 250),
    RevenueData(label: '2025', value: 300),
    RevenueData(label: '2026', value: 0, isFuture: DateTime.now().year < 2026),
  ];

  double get yearlyTotal => yearlyData.fold(0, (sum, data) => sum + data.value);
}
