import 'package:foodie_admin/features/home/data/repositories/mock_revenue_repository.dart';
import 'package:foodie_admin/features/home/domain/entities/revenue_data.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  final MockRevenueRepository _revenueRepository = MockRevenueRepository();

  RxList<RevenueData> todayData = RxList<RevenueData>();
  RxList<RevenueData> weeklyData = RxList<RevenueData>();
  RxList<RevenueData> monthlyData = RxList<RevenueData>();
  RxList<RevenueData> yearlyData = RxList<RevenueData>();

  RxDouble todayTotal = 0.0.obs;
  RxDouble weeklyTotal = 0.0.obs;
  RxDouble monthlyTotal = 0.0.obs;
  RxDouble yearlyTotal = 0.0.obs;

  final filterItem = const [
    "Today",
    "Weekly",
    "Monthly",
    "Yearly",
    "All Time",
    "Custom Range",
  ];

  final RxString _selectedFilter = "Today".obs;

  String get selectedFilter => _selectedFilter.value;

  set selectedFilter(String value) {
    _selectedFilter.value = value;
  }

  @override
  void onInit() {
    super.onInit();
    fetchTodayData();
    fetchWeeklyData();
    fetchMonthlyData();
    fetchYearlyData();
  }

  void fetchTodayData() {
    todayData.assignAll(_revenueRepository.todayData);
    todayTotal.value = _revenueRepository.todayTotal;
  }

  void fetchWeeklyData() {
    weeklyData.assignAll(_revenueRepository.weeklyData);
    weeklyTotal.value = _revenueRepository.weeklyTotal;
  }

  void fetchMonthlyData() {
    monthlyData.assignAll(_revenueRepository.monthlyData);
    monthlyTotal.value = _revenueRepository.monthlyTotal;
  }

  void fetchYearlyData() {
    yearlyData.assignAll(_revenueRepository.yearlyData);
    yearlyTotal.value = _revenueRepository.yearlyTotal;
  }
}
