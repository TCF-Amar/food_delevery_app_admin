import 'package:flutter/material.dart';
import 'package:foodie_admin/core/widgets/index.dart';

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
    return AppContainer.card(
      margin: const EdgeInsets.only(bottom: 20),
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
