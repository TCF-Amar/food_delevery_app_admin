import 'package:foodie_admin/core/utils/app_snackbar.dart';
import 'package:foodie_admin/features/home/data/home_remote_datasourse.dart';
import 'package:foodie_admin/features/home/data/repositories/mock_revenue_repository.dart';
import 'package:foodie_admin/features/home/domain/entities/revenue_data.dart';
import 'package:get/get.dart';
import 'package:foodie_admin/core/utils/logger.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class HomeController extends GetxController {
  final MockRevenueRepository _revenueRepository = MockRevenueRepository();
  final HomeRemoteDatasourse _homeDataSource;

  HomeController({required HomeRemoteDatasourse homeDataSource})
      : _homeDataSource = homeDataSource;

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

  // Real-time status fields
  final RxBool isOnline = false.obs;
  RealtimeChannel? _statusChannel;

  @override
  void onInit() {
    super.onInit();
    fetchTodayData();
    fetchWeeklyData();
    fetchMonthlyData();
    fetchYearlyData();
    fetchInitialOnlineStatus();
    listenToOnlineStatus();
  }

  Future<void> fetchInitialOnlineStatus() async {
    try {
      final status = await _homeDataSource.getOnlineStatus();
      isOnline.value = status;
    } catch (e) {
      AppLogger.d("Failed to fetch initial online status: $e");
    }
  }

  void listenToOnlineStatus() {
    try {
      _statusChannel = _homeDataSource.getOnlineStatusChannel(
        onUpdate: (payload) {
          final newRecord = payload.newRecord;
          if (newRecord.containsKey('is_open')) {
            isOnline.value = newRecord['is_open'] as bool? ?? false;
          }
        },
      );
      _statusChannel?.subscribe();
    } catch (e) {
      AppLogger.d("Failed to start online status subscription: $e");
    }
  }

  Future<void> toggleOnlineStatus(bool value) async {
    final originalValue = isOnline.value;
    isOnline.value = value; // Optimistic update
    try {
      await _homeDataSource.setOnlineStatus(isOnline: value);
    } catch (e) {
      isOnline.value = originalValue; // Revert on failure
      AppSnackBar.error(
        'Could not update status. Please try again.',
        title: 'Update Failed',
      );
    }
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

  @override
  void onClose() {
    _statusChannel?.unsubscribe();
    super.onClose();
  }
}
