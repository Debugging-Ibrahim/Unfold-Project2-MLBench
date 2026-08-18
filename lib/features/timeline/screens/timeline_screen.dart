import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/image_strings.dart';
import '../controllers/timeline_controller.dart';

class UTimelineEvent {
  final String id;
  final String dateHeader;
  final String timeStr;
  final String title;
  final String caption;
  final String imagePath;
  final String tag;
  final String likes;
  final String comments;

  const UTimelineEvent({
    required this.id,
    required this.dateHeader,
    required this.timeStr,
    required this.title,
    required this.caption,
    required this.imagePath,
    required this.tag,
    required this.likes,
    required this.comments,
  });
}

/// TimelineScreen: Vertical Memory Stream & Chronological Timeline (Tab 3 of 4)
class TimelineScreen extends StatelessWidget {
  const TimelineScreen({super.key});

  static const List<UTimelineEvent> events = [
    UTimelineEvent(
      id: '1',
      dateHeader: 'TODAY',
      timeStr: '10:45 AM',
      title: 'Golden Hour Reflections',
      caption: 'Captured the orange dusk light fading over the horizon...',
      imagePath: UImages.onBoardingCollageFeatured,
      tag: '#PHOTOGRAPHY',
      likes: '14.2k',
      comments: '1.2k',
    ),
    UTimelineEvent(
      id: '2',
      dateHeader: 'YESTERDAY',
      timeStr: '04:20 PM',
      title: 'Studio Portrait Experiment',
      caption: 'Testing dramatic shadow contrasts with warm neon lighting.',
      imagePath: UImages.onBoardingCollage1,
      tag: '#PORTRAIT',
      likes: '8.9k',
      comments: '450',
    ),
    UTimelineEvent(
      id: '3',
      dateHeader: 'LAST WEEK',
      timeStr: '09:15 AM',
      title: 'Coastal Morning Walk',
      caption: 'Soft ocean mist and morning waves unfolding serenity.',
      imagePath: UImages.onBoardingCollage3,
      tag: '#TRAVEL',
      likes: '19.5k',
      comments: '2.1k',
    ),
    UTimelineEvent(
      id: '4',
      dateHeader: 'JULY 2026',
      timeStr: '07:30 PM',
      title: 'Urban Architecture Perspective',
      caption: 'Modern geometry meets moody sky gradients.',
      imagePath: UImages.onBoardingCollage2,
      tag: '#DESIGN',
      likes: '22.1k',
      comments: '1.8k',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(TimelineController());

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
              // ── 1. Header (Headline & Subtitle) ──
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'MY TIMELINE',
                      style: TextStyle(
                        fontFamily: 'Boldonse', // Boldonse display font
                        fontSize: 34.0,
                        fontWeight: FontWeight.normal,
                        color: UColors.softWhite,
                        letterSpacing: 1.0,
                      ),
                    ),
                    const SizedBox(height: 6.0),
                    const Text(
                      'Your personal journey & saved memories',
                      style: TextStyle(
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
                        _buildStatCard('42', 'Posts', UColors.brightSun),
                        const SizedBox(width: 10.0),
                        _buildStatCard('12', 'Saved', UColors.dustyBlue),
                        const SizedBox(width: 10.0),
                        _buildStatCard('3', 'Drafts', UColors.mutedLavender),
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

              // ── 4. Vertical Timeline Stream ──
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  children: events.map((event) {
                    return _buildTimelineEventRow(event);
                  }).toList(),
                ),
              ),
            ],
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

  /// Vertical Timeline Event Row with Track Line & Glowing Dot Node
  Widget _buildTimelineEventRow(UTimelineEvent event) {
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

          // Right Content Card Area
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 24.0),
              child: Container(
                padding: const EdgeInsets.all(14.0),
                decoration: BoxDecoration(
                  color: UColors.surface, // Blue Slate #222D49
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
                    // Header Date & Time Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
                          decoration: BoxDecoration(
                            color: UColors.brightSun.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          child: Text(
                            event.dateHeader,
                            style: const TextStyle(
                              fontFamily: 'Manrope',
                              fontSize: 11.0,
                              fontWeight: FontWeight.w800,
                              color: UColors.brightSun,
                              letterSpacing: 0.8,
                            ),
                          ),
                        ),
                        Text(
                          event.timeStr,
                          style: const TextStyle(
                            fontFamily: 'Manrope',
                            fontSize: 11.5,
                            fontWeight: FontWeight.w500,
                            color: UColors.coolGray,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12.0),

                    // Title & Image Preview Row
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Image Thumbnail
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12.0),
                          child: SizedBox(
                            width: 68.0,
                            height: 68.0,
                            child: Image.asset(
                              event.imagePath,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),

                        const SizedBox(width: 12.0),

                        // Title & Caption Snippet
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                event.title,
                                style: const TextStyle(
                                  fontFamily: 'Manrope',
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w700,
                                  color: UColors.softWhite,
                                ),
                              ),
                              const SizedBox(height: 4.0),
                              Text(
                                event.caption,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontFamily: 'Manrope',
                                  fontSize: 12.0,
                                  fontWeight: FontWeight.w400,
                                  color: UColors.coolGray.withValues(alpha: 0.9),
                                  height: 1.3,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12.0),

                    // Tag & Metrics Footer
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          event.tag,
                          style: const TextStyle(
                            fontFamily: 'Manrope',
                            fontSize: 10.5,
                            fontWeight: FontWeight.w700,
                            color: UColors.dustyBlue,
                            letterSpacing: 0.5,
                          ),
                        ),
                        Row(
                          children: [
                            const Icon(
                              Iconsax.heart5,
                              size: 13.0,
                              color: UColors.warmCoral,
                            ),
                            const SizedBox(width: 4.0),
                            Text(
                              event.likes,
                              style: const TextStyle(
                                fontFamily: 'Manrope',
                                fontSize: 11.0,
                                fontWeight: FontWeight.w600,
                                color: UColors.softWhite,
                              ),
                            ),
                            const SizedBox(width: 12.0),
                            const Icon(
                              Iconsax.message,
                              size: 13.0,
                              color: UColors.coolGray,
                            ),
                            const SizedBox(width: 4.0),
                            Text(
                              event.comments,
                              style: const TextStyle(
                                fontFamily: 'Manrope',
                                fontSize: 11.0,
                                fontWeight: FontWeight.w600,
                                color: UColors.softWhite,
                              ),
                            ),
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
