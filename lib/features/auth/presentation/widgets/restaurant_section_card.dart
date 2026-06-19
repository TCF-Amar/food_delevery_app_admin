import 'package:flutter/material.dart';
import 'package:foodie_admin/core/theme/theme_extension.dart';

class RestaurantSectionCard extends StatelessWidget {
  final Widget header;
  final List<Widget> children;

  const RestaurantSectionCard({
    super.key,
    required this.header,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 20),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: context.colors.divider, width: 0.5),
      ),
      color: context.isDark ? context.colors.surface : context.colors.onSurface,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            header,
            const SizedBox(height: 20),
            ...children,
          ],
        ),
      ),
    );
  }
}
