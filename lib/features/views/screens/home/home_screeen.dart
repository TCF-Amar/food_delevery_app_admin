import 'package:flutter/material.dart';

import 'package:foodie_admin/features/views/widgets/app_text.dart';
import 'package:foodie_admin/features/views/widgets/home/home_app_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        HomeAppBar(),
        SliverList(
          delegate: SliverChildBuilderDelegate((context, index) {
            return ListTile(title: AppText("Item $index"));
          }, childCount: 20),
        ),
      ],
    );
  }
}
