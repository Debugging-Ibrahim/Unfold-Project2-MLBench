import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../explore/screens/explore_screen.dart';
import '../../feed/screens/feed_screen.dart';
import '../../profile/screens/profile_screen.dart';
import '../../timeline/screens/timeline_screen.dart';

class NavController extends GetxController {
  static NavController get instance => Get.find();

  final Rx<int> selectedIndex = 0.obs;

  void changeIndex(int index) {
    selectedIndex.value = index;
  }

  /// 4 Unique App Shell Screens: Feed, Explore, My Timeline, Profile.
  final List<Widget> screens = const [
    FeedScreen(),
    ExploreScreen(),
    TimelineScreen(),
    ProfileScreen(),
  ];
}
