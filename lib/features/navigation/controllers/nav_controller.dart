import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../explore/screens/explore_screen.dart';
import '../../feed/screens/feed_screen.dart';
import '../../profile/screens/profile_screen.dart';
import '../../timeline/screens/timeline_screen.dart';

/// NavController: Manages floating bottom navigation tab selection & scroll-to-top feature.
class NavController extends GetxController {
  static NavController get instance => Get.find();

  final Rx<int> selectedIndex = 0.obs;

  /// ScrollControllers for each tab screen to support tapping active tab to scroll to top
  final List<ScrollController> tabScrollControllers = [
    ScrollController(),
    ScrollController(),
    ScrollController(),
    ScrollController(),
  ];

  @override
  void onClose() {
    for (var controller in tabScrollControllers) {
      controller.dispose();
    }
    super.onClose();
  }

  void changeIndex(int index) {
    if (selectedIndex.value == index) {
      // Tapping current tab while already on it -> scroll smoothly to top
      final controller = tabScrollControllers[index];
      if (controller.hasClients) {
        controller.animateTo(
          0.0,
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeOutCubic,
        );
      }
    } else {
      selectedIndex.value = index;
    }
  }

  /// 4 Unique App Shell Screens: Feed, Explore, My Timeline, Profile.
  final List<Widget> screens = const [
    FeedScreen(),
    ExploreScreen(),
    TimelineScreen(),
    ProfileScreen(),
  ];
}
