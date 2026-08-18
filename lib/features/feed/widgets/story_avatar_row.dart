import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/image_strings.dart';
import '../../../utils/popups/snackbars.dart';

class UStoryItem {
  final String id;
  final String name;
  final String imagePath;
  final bool hasUnseenStory;

  const UStoryItem({
    required this.id,
    required this.name,
    required this.imagePath,
    this.hasUnseenStory = false,
  });
}

/// StoryAvatarRow: Full-bleed horizontal story row with "+ New Post" button and enlarged story circles.
class StoryAvatarRow extends StatelessWidget {
  const StoryAvatarRow({super.key});

  static const List<UStoryItem> stories = [
    UStoryItem(
      id: 'you',
      name: 'You',
      imagePath: UImages.onBoardingOrbitHub,
      hasUnseenStory: false,
    ),
    UStoryItem(
      id: 'aria',
      name: 'Aria',
      imagePath: UImages.onBoardingOrbitAvatar1,
      hasUnseenStory: true,
    ),
    UStoryItem(
      id: 'helen',
      name: 'Helen',
      imagePath: UImages.onBoardingOrbitAvatar2,
      hasUnseenStory: true,
    ),
    UStoryItem(
      id: 'doquyen',
      name: 'Doquyen',
      imagePath: UImages.onBoardingOrbitAvatar3,
      hasUnseenStory: false,
    ),
    UStoryItem(
      id: 'sarah',
      name: 'Sarah',
      imagePath: UImages.onBoardingOrbitAvatar4,
      hasUnseenStory: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Section Header Row ("FOLLOWING" + "+ New Post" Button) ──
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'FOLLOWING',
                style: TextStyle(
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
                  USnackbars.showSuccess(
                    title: 'Create Post',
                    message: 'New Post composer will open.',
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
                        'New Post',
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
            padding: const EdgeInsets.symmetric(horizontal: 20.0), // Padding inside scroll viewport
            itemCount: stories.length,
            itemBuilder: (context, index) {
              final story = stories[index];

              return Padding(
                padding: const EdgeInsets.only(right: 18.0),
                child: GestureDetector(
                  onTap: () {
                    USnackbars.showSuccess(
                      title: story.name,
                      message: 'Viewing ${story.name}\'s story.',
                    );
                  },
                  child: Column(
                    children: [
                      // Enlarged Circular Avatar Container (~84px)
                      Container(
                        width: 84.0,
                        height: 84.0,
                        padding: EdgeInsets.all(story.hasUnseenStory ? 3.5 : 0.0),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: story.hasUnseenStory
                              ? Border.all(
                                  color: UColors.brightSun, // Bright Sun yellow story ring
                                  width: 3.0,
                                )
                              : Border.all(
                                  color: UColors.surfaceElevated.withValues(alpha: 0.5),
                                  width: 1.8,
                                ),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(42.0),
                          child: Image.asset(
                            story.imagePath,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                color: UColors.surface,
                                child: const Icon(
                                  Iconsax.user,
                                  color: UColors.coolGray,
                                  size: 36,
                                ),
                              );
                            },
                          ),
                        ),
                      ),

                      const SizedBox(height: 8.0),

                      // Avatar Name Label
                      Text(
                        story.name,
                        style: TextStyle(
                          fontFamily: 'Manrope',
                          fontSize: 12.5,
                          fontWeight: story.id == 'you' ? FontWeight.w700 : FontWeight.w500,
                          color: UColors.softWhite,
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
