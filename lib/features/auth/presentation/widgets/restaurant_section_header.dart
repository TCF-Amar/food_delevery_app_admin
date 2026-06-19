import 'package:flutter/material.dart';
import 'package:foodie_admin/core/theme/theme_extension.dart';
import 'package:foodie_admin/core/widgets/app_text.dart';

class RestaurantSectionHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;

  const RestaurantSectionHeader({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: context.colors.primary.withValues(alpha: 0.01),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: context.colors.primary, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText.medium(
                title,
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: context.colors.textPrimary,
              ),
              const SizedBox(height: 2),
              AppText.small(
                subtitle,
                fontSize: 12,
                color: context.colors.textSecondary,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
