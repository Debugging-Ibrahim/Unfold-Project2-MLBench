import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../common/widgets/app_bottom_nav.dart';
import '../../../utils/constants/colors.dart';
import '../controllers/nav_controller.dart';

/// MainShell: Persistent host shell combining an IndexedStack for the 4 tabs
/// and the floating glassy AppBottomNav overlay bar.
///
/// Back-stack behaviour:
///   • If not on the Feed tab → jump back to Feed tab (no exit).
///   • If on the Feed tab → show "Press back again to exit" toast.
///   • Second back within 2 s → exit the app via SystemNavigator.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  DateTime? _lastBackPressed;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NavController());

    return PopScope(
      canPop: false, // We handle all back presses manually
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;

        // If not on the Feed tab, navigate back to Feed tab first
        if (controller.selectedIndex.value != 0) {
          controller.changeIndex(0);
          return;
        }

        // On Feed tab — double-back-to-exit logic
        final now = DateTime.now();
        if (_lastBackPressed == null ||
            now.difference(_lastBackPressed!) > const Duration(seconds: 2)) {
          _lastBackPressed = now;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text(
                'Press back again to exit',
                style: TextStyle(fontFamily: 'Manrope', color: UColors.softWhite),
              ),
              backgroundColor: UColors.surface,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              margin: const EdgeInsets.fromLTRB(20, 0, 20, 80),
              duration: const Duration(seconds: 2),
            ),
          );
          return;
        }

        // Second back press — exit
        SystemNavigator.pop();
      },
      child: Scaffold(
        backgroundColor: UColors.background,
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

            // 2. Floating Glassy Bottom Navigation Bar
            Obx(
              () => AppBottomNav(
                selectedIndex: controller.selectedIndex.value,
                onTabSelected: controller.changeIndex,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
