import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../common/widgets/shimmer_skeleton.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/image_strings.dart';
import '../../navigation/controllers/nav_controller.dart';
import '../controllers/feed_controller.dart';
import '../widgets/feed_empty_state.dart';
import '../widgets/feed_header.dart';
import '../widgets/post_card.dart';
import '../widgets/story_avatar_row.dart';

/// FeedScreen: Main social feed screen (Tab 1 of 4) matching reference mockups.
class FeedScreen extends StatefulWidget {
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
  ];

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    final navController = Get.find<NavController>();
    _scrollController = navController.tabScrollControllers[0];
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent * 0.8) {
      Get.find<FeedController>().fetchNextPage();
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(FeedController());

    return Scaffold(
      backgroundColor: UColors.background, // Big Stone #141D38
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: controller.refreshFeed,
          color: UColors.brightSun,
          backgroundColor: UColors.surface,
          child: SingleChildScrollView(
            controller: _scrollController,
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

                // 2. Full-Bleed Story Avatar Row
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
                    if (controller.isLoading.value) {
                      return const Column(
                        children: [
                          UPostCardSkeleton(),
                          UPostCardSkeleton(),
                        ],
                      );
                    }

                    if (!controller.hasFollows.value || controller.postsList.isEmpty) {
                      return FeedEmptyState(
                        onExplorePressed: () => Get.find<NavController>().changeIndex(1),
                      );
                    }

                    return Column(
                      children: [
                        ...controller.postsList.map((post) {
                          return Padding(
                            key: ValueKey(post.id),
                            padding: const EdgeInsets.only(bottom: 20.0),
                            child: UPostCard(post: post),
                          );
                        }),
                        if (controller.isLoadingMore.value) ...[
                          const SizedBox(height: 8),
                          const UPostCardSkeleton(),
                        ],
                      ],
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
