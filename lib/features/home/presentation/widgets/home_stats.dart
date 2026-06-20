import 'package:flutter/material.dart';
import 'package:foodie_admin/core/theme/theme_extension.dart';
import 'package:foodie_admin/core/widgets/app_container.dart';
import 'package:foodie_admin/core/widgets/app_text.dart';
import 'package:foodie_admin/features/home/presentation/controllers/home_controller.dart';
import 'package:get/get.dart';

class HomeStats extends StatelessWidget {
  const HomeStats({super.key});

  HomeController get controller => Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: SafeArea(
        child: AppContainer(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // ── Top KPI cards ─────────────────────────────────────────────
              Row(
                spacing: 12,
                children: [
                  Expanded(
                    child: _OrderKpiCard(
                      label: 'RUNNING ORDERS',
                      value: '10',
                      icon: Icons.delivery_dining_rounded,
                    ),
                  ),
                  Expanded(
                    child: _OrderKpiCard(
                      label: 'ORDER REQUESTS',
                      value: '6',
                      icon: Icons.pending_actions_rounded,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),
              // Obx(
              //   () => AppContainer.card(
              //     padding: const EdgeInsets.only(
              //       bottom: 16,
              //       right: 16,
              //       top: 16,
              //     ),
              //     child: Column(
              //       crossAxisAlignment: CrossAxisAlignment.start,
              //       children: [
              //         Padding(
              //           padding: const EdgeInsets.only(left: 18.0),
              //           child: Row(
              //             children: [
              //               CustomDropdown(
              //                 items: controller.filterItem,
              //                 onChanged: (value) {
              //                   controller.selectedFilter = value!;
              //                 },
              //               ),
              //             ],
              //           ),
              //         ),
              //         const SizedBox(height: 24),
              //         LineChartCustom(
              //           duration: const Duration(seconds: 5),
              //           data: controller.weeklyData,
              //         ),
              //       ],
              //     ),
              //   ),
              // ),
           
            ],
          ),
        ),
        ),
      );
    }
  }

  class _OrderKpiCard extends StatelessWidget {
    final String label;
    final String value;
    final IconData icon;

    const _OrderKpiCard({
      required this.label,
      required this.value,
      required this.icon,
    });

    @override
    Widget build(BuildContext context) {
      return AppContainer.card(
        padding: const EdgeInsets.all(16),
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: context.colors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: context.colors.primary, size: 20),
            ),
            const SizedBox(height: 12),
            AppText.large(value, fontSize: 36, fontWeight: FontWeight.bold),
            const SizedBox(height: 4),
            AppText.small(label, color: context.colors.textSecondary),
          ],
        ),
      );
    }
  }

  // Revenue summary — receives plain data, no reactivity needed

  // ignore: unused_element
  class _EmptyState extends StatelessWidget {
    const _EmptyState();

    @override
    Widget build(BuildContext context) {
      return SizedBox(
        height: 220,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.bar_chart_outlined,
              size: 48,
              color: context.colors.textSecondary.withValues(alpha: 0.4),
            ),
            const SizedBox(height: 12),
            AppText.medium(
              'No data available',
              color: context.colors.textSecondary,
            ),
            const SizedBox(height: 4),
            AppText.small(
              'No revenue recorded for this period',
              color: context.colors.textSecondary,
            ),
          ],
        ),
      );
    }
  }

  // ignore: unused_element
  class _ErrorState extends StatelessWidget {
    final String message;
    final VoidCallback onRetry;

    const _ErrorState({required this.message, required this.onRetry});

    @override
    Widget build(BuildContext context) {
      return SizedBox(
        height: 220,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.wifi_off_rounded,
              size: 48,
              color: context.colors.error.withValues(alpha: 0.6),
            ),
            const SizedBox(height: 12),
            AppText.medium('Something went wrong'),
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: AppText.small(
                message,
                color: context.colors.textSecondary,
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 16),
            TextButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Retry'),
            ),
          ],
        ),
      );
    }
  }
