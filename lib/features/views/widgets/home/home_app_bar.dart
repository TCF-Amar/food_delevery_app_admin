import 'package:flutter/material.dart';
import 'package:foodie_admin/core/theme/theme_extension.dart';
import 'package:foodie_admin/features/views/widgets/app_container.dart';
import 'package:foodie_admin/features/views/widgets/app_text.dart';

class HomeAppBar extends StatelessWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return  SliverAppBar(
          pinned: true,
          backgroundColor: context.colors.background,
          surfaceTintColor: Colors.transparent,
          toolbarHeight: 72,
          flexibleSpace: AppContainer(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            color: context.colors.primary,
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
                        color: Colors.white,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(
                            Icons.location_on_outlined,
                            size: 18,
                            color: Colors.white.withOpacity(0.9),
                          ),
                          const SizedBox(width: 6),
                          AppText(
                            "HSR Layout, Bengaluru",
                            fontSize: 14,
                            color: Colors.white.withOpacity(0.9),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                AppContainer(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.18),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    Icons.person_outline,
                    size: 24,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        );
  }
}