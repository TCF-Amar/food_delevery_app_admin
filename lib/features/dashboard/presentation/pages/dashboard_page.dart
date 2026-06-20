import 'package:flutter/material.dart';
import 'package:foodie_admin/core/constant/icons/app_icons.dart';
import 'package:foodie_admin/core/widgets/app_container.dart';
import 'package:foodie_admin/core/widgets/app_svg.dart';
import 'package:foodie_admin/features/dashboard/presentation/controllers/dashboard_controller.dart';
import 'package:foodie_admin/features/home/presentation/pages/home_page.dart';
import 'package:foodie_admin/features/food/presentation/pages/add_food_item_page.dart';
import 'package:foodie_admin/features/food/presentation/pages/food_list_page.dart';
import 'package:get/get.dart';

class DashboardPage extends GetView<DashboardController> {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        body: PageView(
          controller: controller.pageController,
          onPageChanged: controller.changeTab,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            const HomePage(),
            const FoodListPage(),
            const AddFoodItemPage(),
            const Center(child: Text("Notifications")),
            Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Settings Screen"),
                TextButton(
                    onPressed: () => Get.find<DashboardController>().logout(),
                    child: const Text("Logout"))
              ],
            )),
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
