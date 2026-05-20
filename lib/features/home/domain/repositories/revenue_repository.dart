import 'package:foodie_admin/features/home/domain/entities/revenue_data.dart';

abstract class RevenueRepository {
  /// Fetch aggregated revenue data for the given range.
  /// Typically backed by a Supabase / REST call.
  Future<RevenueData> getRevenue(StatsRange range);
}

// Canonical enum — single source of truth
enum StatsRange { today, daily, weekly, monthly, yearly, allTime }

extension StatsRangeX on StatsRange {
  String get label {
    switch (this) {
      case StatsRange.today:
        return 'Today';
      case StatsRange.daily:
        return 'Daily';
      case StatsRange.weekly:
        return 'Weekly';
      case StatsRange.monthly:
        return 'Monthly';
      case StatsRange.yearly:
        return 'Yearly';
      case StatsRange.allTime:
        return 'All Time';
    }
  }
}
