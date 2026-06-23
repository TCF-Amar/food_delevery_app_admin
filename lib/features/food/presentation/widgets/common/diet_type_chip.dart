import 'package:flutter/material.dart';
import 'package:foodie_admin/core/theme/theme_extension.dart';
import 'package:foodie_admin/core/widgets/app_text.dart';

enum DietTypeStyle { pill, square }

class DietTypeChip extends StatelessWidget {
  final bool isVeg;
  final DietTypeStyle style;

  const DietTypeChip({
    super.key,
    required this.isVeg,
    this.style = DietTypeStyle.pill,
  });

  const DietTypeChip.pill({
    super.key,
    required this.isVeg,
  }) : style = DietTypeStyle.pill;

  const DietTypeChip.square({
    super.key,
    required this.isVeg,
  }) : style = DietTypeStyle.square;

  @override
  Widget build(BuildContext context) {
    if (style == DietTypeStyle.square) {
      final color = isVeg ? const Color(0xFF2E7D32) : const Color(0xFFC62828);
      return Container(
        margin: const EdgeInsets.only(top: 3, right: 6),
        width: 14,
        height: 14,
        decoration: BoxDecoration(
          border: Border.all(
            color: color,
            width: 1.5,
          ),
          borderRadius: BorderRadius.circular(2),
        ),
        padding: const EdgeInsets.all(2.5),
        child: Container(
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
      );
    }

    final activeColor = isVeg ? context.colors.success : context.colors.primary;
    final bgColor = activeColor.withValues(alpha: 0.1);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: bgColor,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: activeColor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          AppText.small(
            isVeg ? 'VEGETARIAN' : 'NON-VEGETARIAN',
            color: activeColor,
            fontWeight: FontWeight.bold,
            fontSize: 10,
          ),
        ],
      ),
    );
  }
}
