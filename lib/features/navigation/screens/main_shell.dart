import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../common/widgets/app_bottom_nav.dart';
import '../../../utils/constants/colors.dart';
import '../controllers/nav_controller.dart';

/// MainShell: Persistent host shell combining an IndexedStack for the 4 tabs
/// and the floating glassy AppBottomNav overlay bar.
class MainShell extends StatelessWidget {
  const MainShell({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NavController());

    return Scaffold(
      backgroundColor: UColors.background, // Big Stone #141D38
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          // 1. Tab Body Screens (IndexedStack preserves scroll state per tab)
          Obx(
            () => IndexedStack(
              index: controller.selectedIndex.value,
              children: controller.screens,
            ),
          ),

          // 2. Floating Glassy Bottom Navigation Bar (4 tabs: Feed, Explore, Timeline, Profile)
          Obx(
            () => AppBottomNav(
              selectedIndex: controller.selectedIndex.value,
              onTabSelected: controller.changeIndex,
            ),
          ),
        ],
      ),
    );
  }
}
