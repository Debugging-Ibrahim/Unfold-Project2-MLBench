import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/image_strings.dart';
import '../../../utils/popups/snackbars.dart';
import '../controllers/feed_controller.dart';

/// PostCard: Single dummy post card widget matching reference mockup Image 1.
class PostCard extends StatelessWidget {
  const PostCard({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = FeedController.instance;

    return Container(
      decoration: BoxDecoration(
        color: UColors.surface, // Blue Slate #222D49 card chrome
        borderRadius: BorderRadius.circular(24.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 16.0,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── 1. Poster Header Row (Avatar, Name, Handle/Time, Overflow Menu) ──
          Padding(
            padding: const EdgeInsets.all(14.0),
            child: Row(
              children: [
                // Avatar with yellow story ring
                Container(
                  width: 42.0,
                  height: 42.0,
                  padding: const EdgeInsets.all(2.0),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: UColors.brightSun,
                      width: 2.0,
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20.0),
                    child: Image.asset(
                      UImages.onBoardingOrbitAvatar1,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                const SizedBox(width: 10.0),

                // Poster Name & Timestamp
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Aria Kaur',
                        style: TextStyle(
                          fontFamily: 'Manrope',
                          fontSize: 15.0,
                          fontWeight: FontWeight.w700,
                          color: UColors.softWhite,
                        ),
                      ),
                      const SizedBox(height: 2.0),
                      Text(
                        '@aria.kaur · 2 min ago',
                        style: TextStyle(
                          fontFamily: 'Manrope',
                          fontSize: 12.0,
                          fontWeight: FontWeight.w400,
                          color: UColors.coolGray.withValues(alpha: 0.8),
                        ),
                      ),
                    ],
                  ),
                ),

                // Overflow Three-Dot Button
                IconButton(
                  onPressed: () {
                    USnackbars.showSuccess(
                      title: 'Options',
                      message: 'Post options menu will open.',
                    );
                  },
                  icon: const Icon(
                    Icons.more_horiz_rounded,
                    color: UColors.coolGray,
                    size: 24.0,
                  ),
                ),
              ],
            ),
          ),

          // ── 2. Full-Width Post Image ──
          ClipRRect(
            borderRadius: BorderRadius.circular(16.0),
            child: AspectRatio(
              aspectRatio: 1.0,
              child: Image.asset(
                UImages.onBoardingCollageFeatured, // Midjourney blurred portrait asset
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: UColors.background,
                    child: const Center(
                      child: Icon(
                        Iconsax.image,
                        color: UColors.coolGray,
                        size: 40,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          // ── 3. Overlay Caption ──
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
            child: RichText(
              text: const TextSpan(
                style: TextStyle(
                  fontFamily: 'Manrope',
                  fontSize: 13.5,
                  height: 1.35,
                  color: UColors.softWhite,
                ),
                children: [
                  TextSpan(
                    text: '@aria.kaur ',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: UColors.coolGray,
                    ),
                  ),
                  TextSpan(text: 'Chasing light at golden hour ✨'),
                ],
              ),
            ),
          ),

          // ── 4. Interactive Action Row (Enlarged Like, Comment, Save) ──
          Padding(
            padding: const EdgeInsets.only(left: 14.0, right: 14.0, bottom: 14.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Like Button (Warm Coral #C87578 when active)
                Obx(() {
                  final isLiked = controller.isLiked.value;

                  return GestureDetector(
                    onTap: controller.toggleLike,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 8.0),
                      decoration: BoxDecoration(
                        color: isLiked
                            ? const Color(0xFFC87578).withValues(alpha: 0.18)
                            : UColors.background.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            isLiked ? Iconsax.heart5 : Iconsax.heart,
                            size: 22.0,
                            color: isLiked ? const Color(0xFFC87578) : UColors.softWhite,
                          ),
                          const SizedBox(width: 6.0),
                          Text(
                            '72.4k',
                            style: TextStyle(
                              fontFamily: 'Manrope',
                              fontSize: 13.0,
                              fontWeight: FontWeight.w600,
                              color: isLiked ? const Color(0xFFC87578) : UColors.softWhite,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),

                // Comment Button
                GestureDetector(
                  onTap: () {
                    USnackbars.showSuccess(
                      title: 'Comments',
                      message: 'Comments sheet will open.',
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 8.0),
                    decoration: BoxDecoration(
                      color: UColors.background.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          Iconsax.message,
                          size: 22.0,
                          color: UColors.softWhite,
                        ),
                        SizedBox(width: 6.0),
                        Text(
                          '9.1k',
                          style: TextStyle(
                            fontFamily: 'Manrope',
                            fontSize: 13.0,
                            fontWeight: FontWeight.w600,
                            color: UColors.softWhite,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Save / Bookmark Button (Bright Sun #FCDB32 when active)
                Obx(() {
                  final isSaved = controller.isSaved.value;

                  return GestureDetector(
                    onTap: controller.toggleSave,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 8.0),
                      decoration: BoxDecoration(
                        color: isSaved
                            ? UColors.brightSun.withValues(alpha: 0.18)
                            : UColors.background.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                      child: Icon(
                        isSaved ? Iconsax.archive_15 : Iconsax.archive_1,
                        size: 22.0,
                        color: isSaved ? UColors.brightSun : UColors.softWhite,
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
