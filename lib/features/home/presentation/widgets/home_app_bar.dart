import 'package:flutter/material.dart';
import 'package:foodie_admin/core/theme/theme_extension.dart';
import 'package:foodie_admin/core/widgets/app_container.dart';
import 'package:foodie_admin/core/widgets/app_text.dart';
import 'package:foodie_admin/features/home/presentation/controllers/home_controller.dart';
import 'package:get/get.dart';

class HomeAppBar extends StatelessWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();

    return SliverAppBar(
      pinned: true,
      backgroundColor: context.colors.background,
      surfaceTintColor: context.colors.transparent,
      toolbarHeight: 72,
      flexibleSpace: AppContainer(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const AppText(
                    "Admin, Foodie Restaurant",
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 18,
                      ),
                      const SizedBox(width: 6),
                      AppText(
                        "HSR Layout, Bangalore",
                        fontSize: 14,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Obx(() {
              final isOnline = controller.isOnline.value;
              return Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: isOnline
                          ? context.colors.success.withValues(alpha: 0.15)
                          : context.colors.textSecondary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isOnline
                            ? context.colors.success.withValues(alpha: 0.3)
                            : context.colors.textSecondary.withValues(alpha: 0.2),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: isOnline ? context.colors.success : context.colors.textSecondary,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        AppText(
                          isOnline ? "Open" : "Closed",
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: isOnline ? context.colors.success : context.colors.textSecondary,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Switch.adaptive(
                    value: isOnline,
                    activeThumbColor: context.colors.success,
                    activeTrackColor: context.colors.success.withValues(alpha: 0.2),
                    inactiveThumbColor: context.colors.textSecondary,
                    inactiveTrackColor: context.colors.textSecondary.withValues(alpha: 0.2),
                    onChanged: (value) => controller.toggleOnlineStatus(value),
                  ),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }
}
