import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/text_strings.dart';
import '../../navigation/controllers/nav_controller.dart';
import '../controllers/timeline_controller.dart';

/// TimelineScreen: Vertical Memory Stream — live from Firestore via TimelineController
class TimelineScreen extends StatelessWidget {
  const TimelineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(TimelineController());
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: UColors.background, // Big Stone #141D38
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            HapticFeedback.mediumImpact();
            await controller.fetchUserTimeline();
          },
          color: UColors.brightSun,
          backgroundColor: UColors.surface,
          child: SingleChildScrollView(
            controller: Get.find<NavController>().tabScrollControllers[2],
            physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
            padding: const EdgeInsets.only(
              top: 12.0,
              bottom: 110.0, // Clearance for floating bottom navbar
            ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── 1. Header (Headline & Subtitle) ──
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      UTexts.myTimeline,
                      style: textTheme.displayMedium ?? const TextStyle(
                        fontFamily: 'Boldonse',
                        fontSize: 34.0,
                        fontWeight: FontWeight.normal,
                        color: UColors.softWhite,
                        letterSpacing: 1.0,
                      ),
                    ),
                    const SizedBox(height: 6.0),
                    Text(
                      UTexts.yourPersonalJourney,
                      style: textTheme.bodyMedium ?? const TextStyle(
                        fontFamily: 'Manrope',
                        fontSize: 13.5,
                        fontWeight: FontWeight.w400,
                        color: UColors.coolGray,
                      ),
                    ),

                    const SizedBox(height: 20.0),

                    // ── 2. Stat Summary Cards (42 Posts, 12 Saved, 3 Drafts) ──
                    Row(
                      children: [
                        Obx(() => _buildStatCard('${controller.userPosts.length}', UTexts.postsLabel, UColors.brightSun)),
                        const SizedBox(width: 10.0),
                        Obx(() => _buildStatCard('${controller.savedPosts.length}', UTexts.savedLabel, UColors.warmCoral)),
                        const SizedBox(width: 10.0),
                        _buildStatCard('0', UTexts.draftsLabel, UColors.sage),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24.0),

              // ── 3. Filter Tab Buttons (All, My Posts, Bookmarks) ──
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  children: controller.filters.map((filter) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 10.0),
                      child: Obx(() {
                        final isSelected = controller.activeFilter.value == filter;

                        return GestureDetector(
                          onTap: () => controller.selectFilter(filter),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                            decoration: BoxDecoration(
                              color: isSelected ? UColors.brightSun : UColors.surface,
                              borderRadius: BorderRadius.circular(18.0),
                            ),
                            child: Text(
                              filter,
                              style: TextStyle(
                                fontFamily: 'Manrope',
                                fontSize: 12.5,
                                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                                color: isSelected ? UColors.background : UColors.softWhite,
                              ),
                            ),
                          ),
                        );
                      }),
                    );
                  }).toList(),
                ),
              ),

              const SizedBox(height: 24.0),

              // ── 4. Vertical Timeline Stream (live from Firestore via controller.userPosts) ──
              Obx(() {
                if (controller.isLoading.value) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 40),
                      child: CircularProgressIndicator(color: UColors.brightSun),
                    ),
                  );
                }
                if (controller.userPosts.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 40, horizontal: 20),
                    child: Center(
                      child: Text(
                        'No posts yet. Share your first moment!',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontFamily: 'Manrope', color: UColors.coolGray, fontSize: 14),
                      ),
                    ),
                  );
                }
                final posts = controller.userPosts;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Column(
                    children: posts.map((post) {
                      final created = DateTime.tryParse(post.createdAt) ?? DateTime.now();
                      final now = DateTime.now();
                      final diff = now.difference(created);
                      String dateHeader;
                      if (diff.inDays == 0) {
                        dateHeader = 'TODAY';
                      } else if (diff.inDays == 1) {
                        dateHeader = 'YESTERDAY';
                      } else if (diff.inDays < 7) {
                        dateHeader = '${diff.inDays} DAYS AGO';
                      } else {
                        dateHeader = 'LAST WEEK';
                      }
                      final timeStr = '${created.hour.toString().padLeft(2, '0')}:${created.minute.toString().padLeft(2, '0')}';
                      final tag = post.category.isNotEmpty ? '#${post.category.toUpperCase()}' : '#UNFOLD';

                      return _buildLiveTimelineRow(
                        id: post.id,
                        dateHeader: dateHeader,
                        timeStr: timeStr,
                        caption: post.caption,
                        imageUrl: post.imageUrl,
                        tag: tag,
                        likesCount: post.likesCount,
                        commentsCount: post.commentsCount,
                      );
                    }).toList(),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    ),
  );
  }

  /// Stat Mini Card Helper
  Widget _buildStatCard(String count, String label, Color accentColor) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14.0, horizontal: 12.0),
        decoration: BoxDecoration(
          color: UColors.surface, // Blue Slate #222D49
          borderRadius: BorderRadius.circular(18.0),
          border: Border.all(
            color: accentColor.withValues(alpha: 0.3),
            width: 1.0,
          ),
        ),
        child: Column(
          children: [
            Text(
              count,
              style: TextStyle(
                fontFamily: 'Manrope',
                fontSize: 20.0,
                fontWeight: FontWeight.w800,
                color: accentColor,
              ),
            ),
            const SizedBox(height: 2.0),
            Text(
              label,
              style: const TextStyle(
                fontFamily: 'Manrope',
                fontSize: 12.0,
                fontWeight: FontWeight.w500,
                color: UColors.coolGray,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Live Timeline Row — parameters derived from UPostModel at call site
  Widget _buildLiveTimelineRow({
    required String id,
    required String dateHeader,
    required String timeStr,
    required String caption,
    required String imageUrl,
    required String tag,
    required int likesCount,
    required int commentsCount,
  }) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left Timeline Track Column (Glowing Node + Line)
          SizedBox(
            width: 32.0,
            child: Column(
              children: [
                // Glowing Node Dot
                Container(
                  width: 14.0,
                  height: 14.0,
                  margin: const EdgeInsets.only(top: 4.0),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: UColors.brightSun,
                    boxShadow: [
                      BoxShadow(
                        color: UColors.brightSun.withValues(alpha: 0.6),
                        blurRadius: 10.0,
                        spreadRadius: 2.0,
                      ),
                    ],
                  ),
                ),

                // Vertical Line Track
                Expanded(
                  child: Container(
                    width: 2.0,
                    margin: const EdgeInsets.symmetric(vertical: 6.0),
                    decoration: BoxDecoration(
                      color: UColors.brightSun.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(1.0),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 12.0),

          // Right Content Card
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 24.0),
              child: Container(
                padding: const EdgeInsets.all(14.0),
                decoration: BoxDecoration(
                  color: UColors.surface,
                  borderRadius: BorderRadius.circular(20.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.25),
                      blurRadius: 12.0,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
                          decoration: BoxDecoration(color: UColors.brightSun.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(12.0)),
                          child: Text(dateHeader, style: const TextStyle(fontFamily: 'Manrope', fontSize: 11.0, fontWeight: FontWeight.w800, color: UColors.brightSun, letterSpacing: 0.8)),
                        ),
                        Text(timeStr, style: const TextStyle(fontFamily: 'Manrope', fontSize: 11.5, fontWeight: FontWeight.w500, color: UColors.coolGray)),
                      ],
                    ),

                    const SizedBox(height: 12.0),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12.0),
                          child: SizedBox(
                            width: 68.0,
                            height: 68.0,
                            child: Image.network(
                              imageUrl,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Container(
                                color: UColors.surface,
                                child: const Icon(Iconsax.gallery, color: UColors.coolGray, size: 24),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12.0),
                        Expanded(
                          child: Text(
                            caption,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(fontFamily: 'Manrope', fontSize: 12.0, fontWeight: FontWeight.w400, color: UColors.coolGray.withValues(alpha: 0.9), height: 1.3),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12.0),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(tag, style: const TextStyle(fontFamily: 'Manrope', fontSize: 10.5, fontWeight: FontWeight.w700, color: UColors.dustyBlue, letterSpacing: 0.5)),
                        Row(
                          children: [
                            const Icon(Iconsax.heart5, size: 13.0, color: UColors.warmCoral),
                            const SizedBox(width: 4.0),
                            Text('$likesCount', style: const TextStyle(fontFamily: 'Manrope', fontSize: 11.0, fontWeight: FontWeight.w600, color: UColors.softWhite)),
                            const SizedBox(width: 12.0),
                            const Icon(Iconsax.message, size: 13.0, color: UColors.coolGray),
                            const SizedBox(width: 4.0),
                            Text('$commentsCount', style: const TextStyle(fontFamily: 'Manrope', fontSize: 11.0, fontWeight: FontWeight.w600, color: UColors.softWhite)),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
