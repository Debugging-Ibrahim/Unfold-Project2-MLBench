import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../common/widgets/user_avatar.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/image_strings.dart';
import '../../../utils/constants/text_strings.dart';
import '../../auth/controllers/user_controller.dart';
import '../controllers/feed_controller.dart';
import '../screens/new_post_screen.dart';
import 'story_view_modal.dart';

class UStoryItem {
  final String id;
  final String name;
  final String imagePath;
  final List<String> storyImages;
  final bool hasUnseenStory;

  const UStoryItem({
    required this.id,
    required this.name,
    required this.imagePath,
    required this.storyImages,
    this.hasUnseenStory = false,
  });
}

/// UStoryAvatarRow: Full-bleed horizontal story row with "+ New Post" button and enlarged story circles.
class UStoryAvatarRow extends StatelessWidget {
  const UStoryAvatarRow({super.key});

  static const List<UStoryItem> stories = [
    UStoryItem(
      id: 'you',
      name: 'You',
      imagePath: UImages.onBoardingOrbitHub,
      storyImages: [
        UImages.feedAdrian,
        UImages.onBoardingCollageFeatured,
      ],
      hasUnseenStory: false,
    ),
    UStoryItem(
      id: 'aria',
      name: 'Aria',
      imagePath: UImages.onBoardingOrbitAvatar1,
      storyImages: [
        UImages.feedAloha,
        UImages.feedArtem,
        UImages.onBoardingCollage1,
      ],
      hasUnseenStory: true,
    ),
    UStoryItem(
      id: 'helen',
      name: 'Helen',
      imagePath: UImages.onBoardingOrbitAvatar2,
      storyImages: [
        UImages.feedBlazearth,
        UImages.onBoardingCollage2,
      ],
      hasUnseenStory: true,
    ),
    UStoryItem(
      id: 'doquyen',
      name: 'Doquyen',
      imagePath: UImages.onBoardingOrbitAvatar3,
      storyImages: [
        UImages.feedEthangorosti,
        UImages.onBoardingCollage3,
      ],
      hasUnseenStory: false,
    ),
    UStoryItem(
      id: 'sarah',
      name: 'Sarah',
      imagePath: UImages.onBoardingOrbitAvatar4,
      storyImages: [
        UImages.feedLonny,
        UImages.feedReborn,
        UImages.onBoardingCollage5,
      ],
      hasUnseenStory: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Section Header Row ("FOLLOWING" + "+ New Post" Button) ──
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                UTexts.following,
                style: textTheme.labelMedium ?? const TextStyle(
                  fontFamily: 'Manrope',
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: UColors.coolGray,
                  letterSpacing: 1.2,
                ),
              ),

              // "+ New Post" Pill Button
              GestureDetector(
                onTap: () {
                  Get.to(
                    () => const UNewPostScreen(),
                    transition: Transition.downToUp,
                    duration: const Duration(milliseconds: 320),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                  decoration: BoxDecoration(
                    color: UColors.brightSun, // Bright Sun #FCDB32
                    borderRadius: BorderRadius.circular(20.0),
                    boxShadow: [
                      BoxShadow(
                        color: UColors.brightSun.withValues(alpha: 0.35),
                        blurRadius: 10.0,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.add_rounded,
                        size: 18.0,
                        color: UColors.background,
                      ),
                      SizedBox(width: 4.0),
                      Text(
                        UTexts.newPost,
                        style: TextStyle(
                          fontFamily: 'Manrope',
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: UColors.background,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16.0),

        // ── Full-Bleed Horizontal Scrolling Avatar List (Edge-to-Edge) ──
        SizedBox(
          height: 124.0,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            itemCount: stories.length,
            itemBuilder: (context, index) {
              final story = stories[index];

              return Padding(
                padding: const EdgeInsets.only(right: 18.0),
                child: GestureDetector(
                  onTap: () {
                    FeedController.instance.resetStoryLike();
                    Get.to(
                      () => UStoryViewModal(
                        stories: stories,
                        initialStoryIndex: index,
                      ),
                      transition: Transition.zoom,
                      duration: const Duration(milliseconds: 320),
                      curve: Curves.easeOutCubic,
                    );
                  },
                  child: Column(
                    children: [
                      // Enlarged Circular Avatar Container (~84px)
                      index == 0
                          ? Obx(() {
                              final user = UserController.instance.user.value;
                              return UUserAvatar(
                                imagePath: user.profilePicUrl,
                                size: 84.0,
                                borderWidth: story.hasUnseenStory ? 3.0 : 1.8,
                                borderColor: story.hasUnseenStory
                                    ? UColors.brightSun
                                    : UColors.surfaceElevated.withValues(alpha: 0.5),
                                showBorder: true,
                              );
                            })
                          : UUserAvatar(
                              imagePath: story.imagePath,
                              size: 84.0,
                              borderWidth: story.hasUnseenStory ? 3.0 : 1.8,
                              borderColor: story.hasUnseenStory
                                  ? UColors.brightSun
                                  : UColors.surfaceElevated.withValues(alpha: 0.5),
                              showBorder: true,
                            ),

                      const SizedBox(height: 8.0),

                      // Avatar Name Label
                      index == 0
                          ? Obx(() {
                              final user = UserController.instance.user.value;
                              return Text(
                                user.firstName.isNotEmpty ? user.firstName : 'You',
                                style: textTheme.bodySmall?.copyWith(
                                  fontFamily: 'Manrope',
                                  fontSize: 12.0,
                                  fontWeight: FontWeight.w600,
                                  color: UColors.softWhite,
                                ),
                              );
                            })
                          : Text(
                              story.name,
                              style: textTheme.bodySmall?.copyWith(
                                fontFamily: 'Manrope',
                                fontSize: 12.0,
                                fontWeight: FontWeight.w600,
                                color: story.hasUnseenStory ? UColors.softWhite : UColors.coolGray,
                              ),
                            ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

typedef StoryAvatarRow = UStoryAvatarRow;
