import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/image_strings.dart';
import '../controllers/explore_controller.dart';

class UExploreItem {
  final String id;
  final String title;
  final String creatorName;
  final String creatorHandle;
  final String avatarPath;
  final String imagePath;
  final String category;
  final String likes;
  final double height;

  const UExploreItem({
    required this.id,
    required this.title,
    required this.creatorName,
    required this.creatorHandle,
    required this.avatarPath,
    required this.imagePath,
    required this.category,
    required this.likes,
    required this.height,
  });
}

/// ExploreScreen: Staggered Masonry Grid & Discovery Hub (Tab 2 of 4)
class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  static const List<UExploreItem> items = [
    UExploreItem(
      id: '1',
      title: 'Golden Hour Reflections',
      creatorName: 'Aria Kaur',
      creatorHandle: '@aria.kaur',
      avatarPath: UImages.onBoardingOrbitAvatar1,
      imagePath: UImages.onBoardingCollageFeatured,
      category: 'Photography',
      likes: '14.2k',
      height: 250.0,
    ),
    UExploreItem(
      id: '2',
      title: 'Neon Nights & Cyber City',
      creatorName: 'Helen Chen',
      creatorHandle: '@helen_c',
      avatarPath: UImages.onBoardingOrbitAvatar2,
      imagePath: UImages.onBoardingCollage1,
      category: 'Art',
      likes: '8.9k',
      height: 180.0,
    ),
    UExploreItem(
      id: '3',
      title: 'Minimalist Architecture',
      creatorName: 'Doquyen Pham',
      creatorHandle: '@doquyen_p',
      avatarPath: UImages.onBoardingOrbitAvatar3,
      imagePath: UImages.onBoardingCollage2,
      category: 'Design',
      likes: '22.1k',
      height: 290.0,
    ),
    UExploreItem(
      id: '4',
      title: 'Coastal Escapes',
      creatorName: 'Sarah Jenkins',
      creatorHandle: '@sarah_j',
      avatarPath: UImages.onBoardingOrbitAvatar4,
      imagePath: UImages.onBoardingCollage3,
      category: 'Travel',
      likes: '19.5k',
      height: 210.0,
    ),
    UExploreItem(
      id: '5',
      title: 'Abstract Light Trails',
      creatorName: 'Marcus Vance',
      creatorHandle: '@marcus_v',
      avatarPath: UImages.onBoardingOrbitHub,
      imagePath: UImages.onBoardingCollage5,
      category: 'Photography',
      likes: '11.4k',
      height: 260.0,
    ),
    UExploreItem(
      id: '6',
      title: 'Urban Portraiture',
      creatorName: 'Mira Davis',
      creatorHandle: '@mira_davis',
      avatarPath: UImages.onBoardingOrbitAvatar1,
      imagePath: UImages.onBoardingCollage6,
      category: 'Fashion',
      likes: '34.8k',
      height: 190.0,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ExploreController());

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
              // ── 1. Header (Headline & Search Bar) ──
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'DISCOVER\nCREATORS',
                      style: TextStyle(
                        fontFamily: 'Boldonse', // Boldonse display font
                        fontSize: 34.0,
                        fontWeight: FontWeight.normal,
                        height: 1.5,
                        color: UColors.softWhite,
                        letterSpacing: 0.8,
                      ),
                    ),
                    const SizedBox(height: 16.0),

                    // Search & Filter Input Bar
                    Container(
                      height: 52.0,
                      decoration: BoxDecoration(
                        color: UColors.surface, // Blue Slate #222D49
                        borderRadius: BorderRadius.circular(26.0),
                      ),
                      child: TextField(
                        onChanged: (val) => controller.searchQuery.value = val,
                        style: const TextStyle(
                          fontFamily: 'Manrope',
                          fontSize: 14.0,
                          color: UColors.softWhite,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Search tags, creators, topics...',
                          hintStyle: TextStyle(
                            fontFamily: 'Manrope',
                            fontSize: 13.5,
                            color: UColors.coolGray.withValues(alpha: 0.6),
                          ),
                          prefixIcon: const Icon(
                            Iconsax.search_normal_1,
                            color: UColors.brightSun,
                            size: 20,
                          ),
                          suffixIcon: Container(
                            margin: const EdgeInsets.all(6.0),
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: UColors.background,
                            ),
                            child: const Icon(
                              Iconsax.setting_5,
                              color: UColors.brightSun,
                              size: 16,
                            ),
                          ),
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          contentPadding:
                              const EdgeInsets.symmetric(vertical: 14.0),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20.0),

              // ── 2. Full-Bleed Category Filter Chips Row ──
              SizedBox(
                height: 40.0,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  itemCount: controller.categories.length,
                  itemBuilder: (context, index) {
                    final cat = controller.categories[index];

                    return Padding(
                      padding: const EdgeInsets.only(right: 10.0),
                      child: Obx(() {
                        final isSelected =
                            controller.selectedCategory.value == cat;

                        return GestureDetector(
                          onTap: () => controller.selectCategory(cat),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 18.0, vertical: 10.0),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? UColors.brightSun
                                  : UColors.surface,
                              borderRadius: BorderRadius.circular(20.0),
                              boxShadow: isSelected
                                  ? [
                                      BoxShadow(
                                        color: UColors.brightSun
                                            .withValues(alpha: 0.35),
                                        blurRadius: 10.0,
                                        offset: const Offset(0, 3),
                                      ),
                                    ]
                                  : null,
                            ),
                            child: Center(
                              child: Text(
                                cat,
                                style: TextStyle(
                                  fontFamily: 'Manrope',
                                  fontSize: 13.0,
                                  fontWeight: isSelected
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                  color: isSelected
                                      ? UColors.background
                                      : UColors.softWhite,
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                    );
                  },
                ),
              ),

              const SizedBox(height: 20.0),

              // ── 3. Staggered Masonry Grid ──
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: MasonryGridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  mainAxisSpacing: 14.0,
                  crossAxisSpacing: 14.0,
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final item = items[index];

                    return _buildExploreCard(item);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Staggered Explore Card widget
  Widget _buildExploreCard(UExploreItem item) {
    return Container(
      height: item.height,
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
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20.0),
        child: Stack(
          children: [
            // Background Image
            Positioned.fill(
              child: Image.asset(
                item.imagePath,
                fit: BoxFit.cover,
              ),
            ),

            // Gradient Overlay
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.3),
                      Colors.black.withValues(alpha: 0.85),
                    ],
                  ),
                ),
              ),
            ),

            // Top Category Tag Pill
            Positioned(
              top: 12.0,
              left: 12.0,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
                decoration: BoxDecoration(
                  color: UColors.background.withValues(alpha: 0.75),
                  borderRadius: BorderRadius.circular(12.0),
                  border: Border.all(
                    color: UColors.brightSun.withValues(alpha: 0.4),
                    width: 1.0,
                  ),
                ),
                child: Text(
                  '#${item.category.toUpperCase()}',
                  style: const TextStyle(
                    fontFamily: 'Manrope',
                    fontSize: 10.0,
                    fontWeight: FontWeight.w700,
                    color: UColors.brightSun,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),

            // Bottom Content Overlay (Creator Avatar, Name, Title, Likes)
            Positioned(
              left: 12.0,
              right: 12.0,
              bottom: 12.0,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    item.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontFamily: 'Manrope',
                      fontSize: 13.0,
                      fontWeight: FontWeight.w700,
                      color: UColors.softWhite,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 8.0),
                  Row(
                    children: [
                      // Creator Avatar
                      Container(
                        width: 26.0,
                        height: 26.0,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: UColors.brightSun,
                            width: 1.2,
                          ),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(13.0),
                          child: Image.asset(
                            item.avatarPath,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6.0),

                      // Creator Handle
                      Expanded(
                        child: Text(
                          item.creatorHandle,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: 'Manrope',
                            fontSize: 11.0,
                            fontWeight: FontWeight.w500,
                            color: UColors.coolGray.withValues(alpha: 0.9),
                          ),
                        ),
                      ),

                      // Like Count Badge
                      Row(
                        children: [
                          const Icon(
                            Iconsax.heart5,
                            size: 13.0,
                            color: UColors.warmCoral,
                          ),
                          const SizedBox(width: 3.0),
                          Text(
                            item.likes,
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
          ],
        ),
      ),
    );
  }
}
