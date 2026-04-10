import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:foodie_admin/core/theme/theme_extension.dart';
import 'package:foodie_admin/core/widgets/app_container.dart';
import 'package:foodie_admin/core/widgets/app_text.dart';
import 'package:foodie_admin/core/widgets/line_chart_custom.dart';

class HomeStats extends StatelessWidget {
  const HomeStats({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: SafeArea(
        child: AppContainer(
          padding: const EdgeInsets.all(16),

          // margin: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                spacing: 8,
                children: [
                  Expanded(
                    child: AppContainer.card(
                      padding: const EdgeInsets.all(16),
                      // height: 100,
                      width: double.infinity,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          AppText.large('10', fontSize: 40),
                          const SizedBox(height: 8),
                          AppText.medium(
                            'RUNNING ORDERS',
                            color: context.colors.textSecondary,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: AppContainer.card(
                      padding: const EdgeInsets.all(16),
                      // height: 100,
                      width: double.infinity,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          AppText.large('10', fontSize: 40),
                          const SizedBox(height: 8),
                          AppText.medium(
                            'ORDER REQUESTS',
                            color: context.colors.textSecondary,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 16),
              AppContainer.card(
                padding: const EdgeInsets.all(16),
                // height: 100,
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppContainer(
                          child: Column(
                            children: [
                              AppText.medium(
                                "Total Revenue",
                                color: context.colors.textSecondary,
                              ),
                              AppText.large("₹ 1,00,000"),
                            ],
                          ),
                        ),
                        // Custom drop down Daily, Weekly, Monthly, Yearly, All Time
                        AppContainer(
                          child: DropdownButton<String>(
                            value: "Daily",
                            items:
                                <String>[
                                  'Daily',
                                  'Weekly',
                                  'Monthly',
                                  'Yearly',
                                  'All Time',
                                ].map<DropdownMenuItem<String>>((String value) {
                                  return DropdownMenuItem<String>(
                                    value: value,
                                    child: AppText.medium(value),
                                  );
                                }).toList(),
                            onChanged: (String? newValue) {},
                          ),
                        ),
                        AppContainer(
                          child: TextButton(
                            onPressed: () {},
                            child: AppText.medium(
                              "See Details",
                              color: context.colors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    // LineChartCustom(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
