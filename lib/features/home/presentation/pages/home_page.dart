import 'package:flutter/material.dart';
import 'package:foodie_admin/features/home/presentation/widgets/home_app_bar.dart';
import 'package:foodie_admin/features/home/presentation/widgets/home_stats.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const CustomScrollView(
      slivers: [
        HomeAppBar(),
        HomeStats(),
      ],
    );
  }
}
