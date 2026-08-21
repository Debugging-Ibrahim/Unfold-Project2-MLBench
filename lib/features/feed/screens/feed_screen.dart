import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/image_strings.dart';
import '../../navigation/controllers/nav_controller.dart';
import '../controllers/feed_controller.dart';
import '../widgets/feed_empty_state.dart';
import '../widgets/feed_header.dart';
import '../widgets/post_card.dart';
import '../widgets/story_avatar_row.dart';

/// FeedScreen: Main social feed screen (Tab 1 of 4) matching reference mockups.
class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  static const List<UPostData> seededPosts = [
    UPostData(
      id: 'p1',
      userName: 'Aria Kaur',
      userHandle: '@aria.kaur',
      userAvatar: UImages.onBoardingOrbitAvatar1,
      timeAgo: '2 min ago',
      postImage: UImages.feedAdrian,
      caption: 'Chasing light at golden hour ✨',
      likesCount: '72.4k',
      commentsCount: '9.1k',
      initialIsLiked: true,
    ),
    UPostData(
      id: 'p2',
      userName: 'Helen Miller',
      userHandle: '@helen_m',
      userAvatar: UImages.onBoardingOrbitAvatar2,
      timeAgo: '15 min ago',
      postImage: UImages.onBoardingCollageFeatured,
      caption: 'Urban reflections & moody shadows in the heart of the city 🏙️',
      likesCount: '45.8k',
      commentsCount: '3.4k',
    ),
    UPostData(
      id: 'p3',
      userName: 'Doquyen Pham',
      userHandle: '@doquyen_p',
      userAvatar: UImages.onBoardingOrbitAvatar3,
      timeAgo: '42 min ago',
      postImage: UImages.feedAloha,
      caption: 'Ocean breeze and tropical vibes 🌊🌴',
      likesCount: '88.1k',
      commentsCount: '12.3k',
      initialIsSaved: true,
    ),
    UPostData(
      id: 'p4',
      userName: 'Sarah Connor',
      userHandle: '@sarah_c',
      userAvatar: UImages.onBoardingOrbitAvatar4,
      timeAgo: '1h ago',
      postImage: UImages.feedArtem,
      caption: 'Wandering through timeless architecture and vintage vibes 🏛️',
      likesCount: '34.2k',
      commentsCount: '2.8k',
    ),
    UPostData(
      id: 'p5',
      userName: 'Mira Davis',
      userHandle: '@mira_davis',
      userAvatar: UImages.onBoardingOrbitHub,
      timeAgo: '3h ago',
      postImage: UImages.feedBlazearth,
      caption: 'Expressing motion and raw contrast through film photography 🎞️',
      likesCount: '112.5k',
      commentsCount: '15.9k',
      initialIsLiked: true,
    ),
    UPostData(
      id: 'p6',
      userName: 'Leo Vance',
      userHandle: '@leo_vance',
      userAvatar: UImages.onBoardingOrbitAvatar1,
      timeAgo: '5h ago',
      postImage: UImages.feedEthangorosti,
      caption: 'Serene mountain peaks above the cloud line ⛰️☁️',
      likesCount: '59.3k',
      commentsCount: '4.7k',
    ),
    UPostData(
      id: 'p7',
      userName: 'Elena Rostova',
      userHandle: '@elena_r',
      userAvatar: UImages.onBoardingOrbitAvatar2,
      timeAgo: '8h ago',
      postImage: UImages.feedLonny,
      caption: 'Lost in aesthetic neon lights and midnight rain 🌌',
      likesCount: '91.0k',
      commentsCount: '8.5k',
    ),
    UPostData(
      id: 'p8',
      userName: 'Kaelen Vox',
      userHandle: '@kaelen_v',
      userAvatar: UImages.onBoardingOrbitAvatar3,
      timeAgo: '12h ago',
      postImage: UImages.feedReborn,
      caption: 'Capturing pure emotion and raw story frames 🎬',
      likesCount: '67.4k',
      commentsCount: '6.1k',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(FeedController());
    final navController = Get.find<NavController>();

    return Scaffold(
      backgroundColor: UColors.background, // Big Stone #141D38
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: controller.refreshFeed,
          color: UColors.brightSun,
          backgroundColor: UColors.surface,
          child: SingleChildScrollView(
            controller: navController.tabScrollControllers[0],
            physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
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

                // 3. Feed Post Stream (Reactive from controller.postsList)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Obx(() {
                    if (!controller.hasFollows.value) {
                      return FeedEmptyState(
                        onExplorePressed: () => navController.changeIndex(1),
                      );
                    }

                    return Column(
                      children: controller.postsList.map((post) {
                        return Padding(
                          key: ValueKey(post.id),
                          padding: const EdgeInsets.only(bottom: 20.0),
                          child: UPostCard(post: post),
                        );
                      }).toList(),
                    );
                  }),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
