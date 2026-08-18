import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../utils/constants/colors.dart';
import '../../navigation/controllers/nav_controller.dart';
import '../controllers/feed_controller.dart';
import '../widgets/feed_empty_state.dart';
import '../widgets/feed_header.dart';
import '../widgets/post_card.dart';
import '../widgets/story_avatar_row.dart';

/// FeedScreen: Main social feed screen (Tab 1 of 4) matching reference mockups.
class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(FeedController());
    final navController = Get.find<NavController>();

    return Scaffold(
      backgroundColor: UColors.background, // Big Stone #141D38
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.only(
            top: 12.0,
            bottom: 110.0, // Clearance for floating bottom navbar
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Header (Greeting, Boldonse "YOUR SOCIAL SPACE", Notification & Message icons)
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: FeedHeader(),
              ),

              const SizedBox(height: 24.0),

              // 2. Full-Bleed Story Avatar Row (Scrolls 100% full screen width edge-to-edge)
              const StoryAvatarRow(),

              const SizedBox(height: 16.0),

              // Subtle Divider
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Divider(
                  color: UColors.surface.withValues(alpha: 0.6),
                  thickness: 1.0,
                ),
              ),

              const SizedBox(height: 16.0),

              // Demo State Switcher Toggle Pill (Allows testing Post vs Empty State)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Center(
                  child: GestureDetector(
                    onTap: controller.toggleHasFollows,
                    child: Obx(
                      () => Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 5.0),
                        decoration: BoxDecoration(
                          color: UColors.surface.withValues(alpha: 0.6),
                          borderRadius: BorderRadius.circular(14.0),
                        ),
                        child: Text(
                          controller.hasFollows.value
                              ? '⚡ Tap to view Empty State Demo'
                              : '⚡ Tap to view Feed Post Demo',
                          style: const TextStyle(
                            fontFamily: 'Manrope',
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            color: UColors.brightSun,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16.0),

              // 3. Dynamic Body (Post Card when hasFollows == true vs Empty State when false)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Obx(() {
                  if (!controller.hasFollows.value) {
                    return FeedEmptyState(
                      onExplorePressed: () => navController.changeIndex(1),
                    );
                  }

                  return const PostCard();
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
