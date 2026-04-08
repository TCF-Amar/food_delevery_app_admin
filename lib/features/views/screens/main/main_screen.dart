import 'package:flutter/material.dart';
import 'package:foodie_admin/core/constant/icons/app_icons.dart';
import 'package:foodie_admin/features/views/widgets/app_container.dart';
import 'package:foodie_admin/features/views/widgets/app_svg.dart';
import 'package:foodie_admin/features/controllers/main/main_controller.dart';
import 'package:foodie_admin/features/views/screens/home/home_screeen.dart';
import 'package:get/state_manager.dart';

class MainScreen extends GetView<MainController> {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        body: PageView(
          controller: controller.pageController,
          onPageChanged: controller.changeTab,
          physics: const NeverScrollableScrollPhysics(),
          children: const [
            HomeScreen(),
            Center(child: Text("Orders Screen")),
            Center(child: Text("Add / Create")),
            Center(child: Text("Notifications")),
            Center(child: Text("Settings Screen")),
          ],
        ),
        bottomNavigationBar: _CurvedNavBar(
          currentIndex: controller.currentIndex.value,
          onTap: controller.changeTab,
        ),
      ),
    );
  }
}

class _CurvedNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const _CurvedNavBar({required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final Color active = Theme.of(context).colorScheme.primary;
    final Color inactive = Colors.grey.shade500;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
        child: AppContainer.card(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          // decoration: BoxDecoration(
          //   // color: Colors.white,
          //   borderRadius: BorderRadius.circular(24),
          //   boxShadow: [
          //     BoxShadow(
          //       color: Colors.black.withOpacity(0.06),
          //       blurRadius: 20,
          //       offset: const Offset(0, 10),
          //     ),
          //   ],
          // ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _NavItem(
                icon: AppIcons.grid,
                isActive: currentIndex == 0,
                activeColor: active,
                inactiveColor: inactive,
                onTap: () => onTap(0),
              ),
              _NavItem(
                icon: AppIcons.menu2,
                isActive: currentIndex == 1,
                activeColor: active,
                inactiveColor: inactive,
                onTap: () => onTap(1),
              ),
              _CenterAction(
                isActive: currentIndex == 2,
                activeColor: active,
                inactiveColor: inactive,
                onTap: () => onTap(2),
              ),
              _NavItem(
                icon: AppIcons.bell,
                isActive: currentIndex == 3,
                activeColor: active,
                inactiveColor: inactive,
                onTap: () => onTap(3),
              ),
              _NavItem(
                icon: AppIcons.user,
                isActive: currentIndex == 4,
                activeColor: active,
                inactiveColor: inactive,
                onTap: () => onTap(4),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String icon;
  final bool isActive;
  final Color activeColor;
  final Color inactiveColor;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.isActive,
    required this.activeColor,
    required this.inactiveColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AppContainer(
        width: 48,
        height: 48,
        padding: const EdgeInsets.all(12),
        child: AppSvg.asset(
          icon,
          color: isActive ? activeColor : inactiveColor,
          width: 24,
          height: 24,
        ),
      ),
    );
  }
}

class _CenterAction extends StatelessWidget {
  final bool isActive;
  final Color activeColor;
  final Color inactiveColor;
  final VoidCallback onTap;

  const _CenterAction({
    required this.isActive,
    required this.activeColor,
    required this.inactiveColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: Colors.transparent,
          shape: BoxShape.circle,
          border: Border.all(color: activeColor, width: 1.5),
        ),
        child: Icon(Icons.add, color: activeColor, size: 35),
      ),
    );
  }
}
