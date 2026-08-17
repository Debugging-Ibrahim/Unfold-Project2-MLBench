import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../utils/constants/colors.dart';
import '../../feed/screens/feed_screen.dart';

class NavController extends GetxController {
  static NavController get instance => Get.find();

  final Rx<int> selectedIndex = 0.obs;

  void changeIndex(int index) {
    selectedIndex.value = index;
  }

  /// 4 Tabs: Feed (FeedScreen), Explore, My Timeline, Profile.
  final List<Widget> screens = [
    const FeedScreen(),
    const _TabPlaceholderScreen(
      title: 'EXPLORE',
      subtitle: 'Search topics, trending tags, and new creators.',
      icon: Icons.explore_rounded,
    ),
    const _TabPlaceholderScreen(
      title: 'MY TIMELINE',
      subtitle: 'Review your personal history, saved posts, and activity.',
      icon: Icons.history_toggle_off_rounded,
    ),
    const _TabPlaceholderScreen(
      title: 'PROFILE',
      subtitle: 'Manage your profile details, settings, and media.',
      icon: Icons.person_rounded,
    ),
  ];
}

class _TabPlaceholderScreen extends StatelessWidget {
  const _TabPlaceholderScreen({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: UColors.background, // Big Stone #141D38
      width: double.infinity,
      height: double.infinity,
      padding: const EdgeInsets.all(32.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: UColors.brightSun.withValues(alpha: 0.12),
              border: Border.all(
                color: UColors.brightSun.withValues(alpha: 0.3),
                width: 1.5,
              ),
            ),
            child: Icon(icon, size: 48.0, color: UColors.brightSun),
          ),
          const SizedBox(height: 24.0),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'Boldonse', // Boldonse display font for main app screens
              fontSize: 34.0,
              fontWeight: FontWeight.normal,
              color: UColors.softWhite,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 12.0),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'Manrope',
              fontSize: 15.0,
              fontWeight: FontWeight.w400,
              color: UColors.coolGray,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
