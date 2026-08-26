import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../common/widgets/shimmer_skeleton.dart';
import '../../../common/widgets/user_avatar.dart';
import '../../../data/repositories/user_repository.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/image_strings.dart';
import '../../../utils/constants/text_strings.dart';
import '../../auth/controllers/user_controller.dart';
import '../../navigation/controllers/nav_controller.dart';
import '../controllers/explore_controller.dart';
import '../controllers/public_profile_controller.dart';
import 'public_profile_screen.dart';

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

/// ExploreScreen: Username Search & Interest-Based Discover (Tab 2 of 4)
class UExploreScreen extends StatelessWidget {
  const UExploreScreen({super.key});

  static const List<UExploreItem> exploreItems = [
    UExploreItem(
      id: '1',
      title: 'Neon Horizon Cityscape',
      creatorName: 'Aria Kaur',
      creatorHandle: '@aria.kaur',
      avatarPath: UImages.onBoardingOrbitAvatar1,
      imagePath: UImages.feedAloha,
      category: 'Photography',
      likes: '14.2k',
      height: 240.0,
    ),
    UExploreItem(
      id: '2',
      title: 'Tropical Ocean Escape',
      creatorName: 'Doquyen Pham',
      creatorHandle: '@doquyen_p',
      avatarPath: UImages.onBoardingOrbitAvatar3,
      imagePath: UImages.feedAloha,
      category: 'Travel',
      likes: '28.9k',
      height: 190.0,
    ),
    UExploreItem(
      id: '3',
      title: 'Timeless Classical Architecture',
      creatorName: 'Sarah Jenkins',
      creatorHandle: '@sarah_j',
      avatarPath: UImages.onBoardingOrbitAvatar4,
      imagePath: UImages.feedArtem,
      category: 'Design',
      likes: '22.1k',
      height: 290.0,
    ),
    UExploreItem(
      id: '4',
      title: 'High Contrast Film Frames',
      creatorName: 'Mira Davis',
      creatorHandle: '@mira_davis',
      avatarPath: UImages.onBoardingOrbitHub,
      imagePath: UImages.feedBlazearth,
      category: 'Art',
      likes: '35.5k',
      height: 210.0,
    ),
    UExploreItem(
      id: '5',
      title: 'Majestic Cloud Line & Peaks',
      creatorName: 'Leo Vance',
      creatorHandle: '@leo_vance',
      avatarPath: UImages.onBoardingOrbitAvatar1,
      imagePath: UImages.feedEthangorosti,
      category: 'Nature',
      likes: '19.4k',
      height: 260.0,
    ),
    UExploreItem(
      id: '6',
      title: 'Aesthetic Rain & Cyber Neon',
      creatorName: 'Elena Rostova',
      creatorHandle: '@elena_r',
      avatarPath: UImages.onBoardingOrbitAvatar2,
      imagePath: UImages.feedLonny,
      category: 'Fashion',
      likes: '44.8k',
      height: 220.0,
    ),
    UExploreItem(
      id: '7',
      title: 'Cinematic Storytelling',
      creatorName: 'Kaelen Vox',
      creatorHandle: '@kaelen_v',
      avatarPath: UImages.onBoardingOrbitAvatar3,
      imagePath: UImages.feedReborn,
      category: 'Tech',
      likes: '18.3k',
      height: 240.0,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ExploreController());
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: UColors.background, // Big Stone #141D38
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            await controller.fetchRecommended();
          },
          color: UColors.brightSun,
          backgroundColor: UColors.surface,
          child: SingleChildScrollView(
            controller: Get.find<NavController>().tabScrollControllers[1],
            physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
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
                      Text(
                        UTexts.discoverCreators,
                        style: textTheme.displayMedium ?? const TextStyle(
                          fontFamily: 'Boldonse',
                          fontSize: 34.0,
                          fontWeight: FontWeight.normal,
                          height: 1.15,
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
                          onChanged: (val) => controller.searchUsers(val),
                          style: const TextStyle(
                            fontFamily: 'Manrope',
                            fontSize: 14.0,
                            color: UColors.softWhite,
                          ),
                          decoration: InputDecoration(
                            hintText: UTexts.searchPlaceholder,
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
                            suffixIcon: Obx(() {
                              if (controller.searchQuery.value.isNotEmpty) {
                                return IconButton(
                                  icon: const Icon(Icons.close, color: UColors.coolGray, size: 18),
                                  onPressed: () => controller.searchUsers(''),
                                );
                              }
                              // Filter icon — opens category picker bottom sheet
                              return GestureDetector(
                                onTap: () {
                                  showModalBottomSheet(
                                    context: context,
                                    backgroundColor: UColors.surface,
                                    useSafeArea: true,
                                    shape: const RoundedRectangleBorder(
                                      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                                    ),
                                    builder: (ctx) => Container(
                                      padding: const EdgeInsets.fromLTRB(24, 12, 24, 32),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: UColors.coolGray.withValues(alpha: 0.4), borderRadius: BorderRadius.circular(2)))),
                                          const SizedBox(height: 16),
                                          const Text('Filter by Category', style: TextStyle(fontFamily: 'Manrope', fontSize: 18, fontWeight: FontWeight.w800, color: UColors.softWhite)),
                                          const SizedBox(height: 16),
                                          Wrap(
                                            spacing: 10,
                                            runSpacing: 10,
                                            children: controller.categories.map((cat) {
                                              return Obx(() {
                                                final sel = controller.selectedCategory.value == cat;
                                                return GestureDetector(
                                                  onTap: () { controller.selectCategory(cat); Navigator.pop(ctx); },
                                                  child: AnimatedContainer(
                                                    duration: const Duration(milliseconds: 200),
                                                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                                                    decoration: BoxDecoration(
                                                      color: sel ? UColors.brightSun : UColors.background,
                                                      borderRadius: BorderRadius.circular(20),
                                                      border: sel ? null : Border.all(color: UColors.softWhite.withValues(alpha: 0.15)),
                                                    ),
                                                    child: Text(cat, style: TextStyle(fontFamily: 'Manrope', fontSize: 13, fontWeight: sel ? FontWeight.w700 : FontWeight.w500, color: sel ? UColors.background : UColors.softWhite)),
                                                  ),
                                                );
                                              });
                                            }).toList(),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                                child: Container(
                                  margin: const EdgeInsets.all(6.0),
                                  decoration: const BoxDecoration(shape: BoxShape.circle, color: UColors.background),
                                  child: const Icon(Iconsax.setting_5, color: UColors.brightSun, size: 16),
                                ),
                              );
                            }),
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(vertical: 14.0),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20.0),

                // ── Search Results vs Staggered Grid ──
                Obx(() {
                  if (controller.searchQuery.value.isNotEmpty) {
                    // Render User Search Results
                    if (controller.isSearching.value) {
                      return const Padding(
                        padding: EdgeInsets.all(40.0),
                        child: Center(
                          child: CircularProgressIndicator(color: UColors.brightSun),
                        ),
                      );
                    }

                    if (controller.searchResults.isEmpty) {
                      return Padding(
                        padding: const EdgeInsets.all(40.0),
                        child: Center(
                          child: Column(
                            children: [
                              const Icon(Iconsax.user_search, color: UColors.coolGray, size: 48),
                              const SizedBox(height: 12),
                              Text(
                                'No creators found matching "${controller.searchQuery.value}"',
                                style: const TextStyle(
                                  fontFamily: 'Manrope',
                                  color: UColors.softWhite,
                                  fontSize: 14,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      );
                    }

                    return ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      itemCount: controller.searchResults.length,
                      separatorBuilder: (context, index) => const SizedBox(height: 12.0),
                      itemBuilder: (context, index) {
                        final targetUser = controller.searchResults[index];
                        return _UserSearchResultTile(targetUser: targetUser);
                      },
                    );
                  }

                  // ── Default View: Suggested Users + Discover Grid ──
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ── A. "Suggested for You" section ──
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Suggested for You',
                              style: TextStyle(
                                fontFamily: 'Manrope',
                                fontSize: 18.0,
                                fontWeight: FontWeight.w800,
                                color: UColors.softWhite,
                              ),
                            ),
                            GestureDetector(
                              onTap: controller.fetchRecommended,
                              child: const Text(
                                'Refresh',
                                style: TextStyle(
                                  fontFamily: 'Manrope',
                                  fontSize: 13.0,
                                  fontWeight: FontWeight.w600,
                                  color: UColors.brightSun,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 12.0),

                      // Live recommended user tiles
                      Obx(() {
                        final currentUid = UserController.instance.user.value.id;
                        final suggested = controller.recommendedUsers
                            .where((u) => u.id != currentUid)
                            .toList();

                        if (controller.isSearching.value) {
                          return const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
                            child: Column(
                              children: [
                                UShimmerEffect(width: double.infinity, height: 70, radius: 20),
                                SizedBox(height: 12),
                                UShimmerEffect(width: double.infinity, height: 70, radius: 20),
                              ],
                            ),
                          );
                        }

                        if (suggested.isEmpty) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
                            child: Container(
                              padding: const EdgeInsets.all(20.0),
                              decoration: BoxDecoration(
                                color: UColors.surface,
                                borderRadius: BorderRadius.circular(20.0),
                                border: Border.all(color: UColors.softWhite.withValues(alpha: 0.06)),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Iconsax.people, color: UColors.coolGray, size: 28),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Text('No suggestions yet', style: TextStyle(fontFamily: 'Manrope', fontSize: 14, fontWeight: FontWeight.w600, color: UColors.softWhite)),
                                        const SizedBox(height: 4),
                                        Text('Add interests in your profile to discover creators', style: TextStyle(fontFamily: 'Manrope', fontSize: 12, color: UColors.coolGray.withValues(alpha: 0.8))),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }

                        return ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          padding: const EdgeInsets.symmetric(horizontal: 20.0),
                          itemCount: suggested.length > 5 ? 5 : suggested.length, // cap at 5 in default view
                          separatorBuilder: (_, __) => const SizedBox(height: 12.0),
                          itemBuilder: (context, index) {
                            return _UserSearchResultTile(targetUser: suggested[index]);
                          },
                        );
                      }),

                      const SizedBox(height: 28.0),

                      // ── B. "Discover" section divider ──
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: Row(
                          children: [
                            Expanded(child: Divider(color: UColors.softWhite.withValues(alpha: 0.1), height: 1)),
                            const SizedBox(width: 12),
                            const Text(
                              'Discover',
                              style: TextStyle(
                                fontFamily: 'Manrope',
                                fontSize: 18.0,
                                fontWeight: FontWeight.w800,
                                color: UColors.softWhite,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(child: Divider(color: UColors.softWhite.withValues(alpha: 0.1), height: 1)),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16.0),

                      // Full-Bleed Category Filter Chips Row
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
                                final isSelected = controller.selectedCategory.value == cat;
                                return GestureDetector(
                                  onTap: () {
                                  HapticFeedback.selectionClick();
                                  controller.selectCategory(cat);
                                },
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 200),
                                    padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 10.0),
                                    decoration: BoxDecoration(
                                      color: isSelected ? UColors.brightSun : UColors.surface,
                                      borderRadius: BorderRadius.circular(20.0),
                                      border: isSelected
                                          ? null
                                          : Border.all(
                                              color: UColors.softWhite.withValues(alpha: 0.1),
                                              width: 1.0,
                                            ),
                                    ),
                                    child: Text(
                                      cat,
                                      style: TextStyle(
                                        fontFamily: 'Manrope',
                                        fontSize: 13.0,
                                        fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                                        color: isSelected ? UColors.background : UColors.softWhite,
                                      ),
                                    ),
                                  ),
                                );
                              }),
                            );
                          },
                        ),
                      ),

                      const SizedBox(height: 24.0),

                      // Staggered Pinterest-Style Grid
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: MasonryGridView.count(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          crossAxisCount: 2,
                          mainAxisSpacing: 16.0,
                          crossAxisSpacing: 16.0,
                          itemCount: exploreItems
                              .where((item) => controller.selectedCategory.value == 'All' || item.category == controller.selectedCategory.value)
                              .length,
                          itemBuilder: (context, index) {
                            final filtered = exploreItems
                                .where((item) => controller.selectedCategory.value == 'All' || item.category == controller.selectedCategory.value)
                                .toList();
                            final item = filtered[index];

                            return Container(
                              height: item.height,
                              decoration: BoxDecoration(
                                color: UColors.surface,
                                borderRadius: BorderRadius.circular(22.0),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(22.0),
                                child: Stack(
                                  children: [
                                    Positioned.fill(
                                      child: Image.asset(
                                        item.imagePath,
                                        fit: BoxFit.cover,
                                      ),
                                    ),

                                    // Bottom Creator Info Overlay
                                    Positioned(
                                      bottom: 0,
                                      left: 0,
                                      right: 0,
                                      child: Container(
                                        padding: const EdgeInsets.all(12.0),
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            begin: Alignment.bottomCenter,
                                            end: Alignment.topCenter,
                                            colors: [
                                              Colors.black.withValues(alpha: 0.85),
                                              Colors.transparent,
                                            ],
                                          ),
                                        ),
                                        child: Row(
                                          children: [
                                            UUserAvatar(
                                              imagePath: item.avatarPath,
                                              size: 30.0,
                                              borderWidth: 1.5,
                                            ),
                                            const SizedBox(width: 8.0),
                                            Expanded(
                                              child: Text(
                                                item.creatorName,
                                                style: const TextStyle(
                                                  fontFamily: 'Manrope',
                                                  fontSize: 12.0,
                                                  fontWeight: FontWeight.w700,
                                                  color: UColors.softWhite,
                                                ),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ],
                                        ),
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
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// User Search Result Tile with Live Follow / Unfollow Button
class _UserSearchResultTile extends StatelessWidget {
  const _UserSearchResultTile({required this.targetUser});

  final UUserModel targetUser;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Obx(() {
      final currentUser = UserController.instance.user.value;
      final isFollowing = currentUser.following.contains(targetUser.id);

      return GestureDetector(
        onTap: () {
          // Register a per-userId scoped controller BEFORE navigation.
          // Tag = userId ensures each profile gets its own isolated instance.
          Get.put(
            PublicProfileController(userId: targetUser.id, snapshot: targetUser),
            tag: targetUser.id,
          );
          Get.to(() => UPublicProfileScreen(userId: targetUser.id));
        },
        child: Container(
          padding: const EdgeInsets.all(14.0),
          decoration: BoxDecoration(
            color: UColors.surface,
            borderRadius: BorderRadius.circular(20.0),
          ),
          child: Row(
            children: [
              UUserAvatar(
                imagePath: targetUser.profilePicUrl,
                initials: targetUser.initials,
                size: 50.0,
                borderWidth: 2.0,
                borderColor: UColors.brightSun,
              ),
              const SizedBox(width: 14.0),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      targetUser.fullName.isNotEmpty ? targetUser.fullName : targetUser.username,
                      style: textTheme.titleMedium?.copyWith(
                        fontFamily: 'Manrope',
                        fontWeight: FontWeight.w700,
                        color: UColors.softWhite,
                      ),
                    ),
                    Text(
                      targetUser.handle,
                      style: textTheme.bodySmall?.copyWith(
                        color: UColors.brightSun,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (targetUser.bio.isNotEmpty) ...[
                      const SizedBox(height: 4.0),
                      Text(
                        targetUser.bio,
                        style: textTheme.bodySmall?.copyWith(
                          color: UColors.coolGray,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 10.0),

              // Dynamic Follow / Unfollow Button
              GestureDetector(
                onTap: () async {
                  if (isFollowing) {
                    // Unfollow confirmation bottom sheet
                    final confirm = await showModalBottomSheet<bool>(
                      context: context,
                      backgroundColor: UColors.surface,
                      useSafeArea: true,
                      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
                      builder: (ctx) => Container(
                        padding: const EdgeInsets.fromLTRB(24, 12, 24, 32),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(width: 40, height: 4, decoration: BoxDecoration(color: UColors.coolGray.withValues(alpha: 0.4), borderRadius: BorderRadius.circular(2))),
                            const SizedBox(height: 20),
                            UUserAvatar(imagePath: targetUser.profilePicUrl, initials: targetUser.initials, size: 52, borderWidth: 2, borderColor: UColors.brightSun),
                            const SizedBox(height: 12),
                            Text('Unfollow ${targetUser.handle}?', style: const TextStyle(fontFamily: 'Manrope', fontSize: 18, fontWeight: FontWeight.w800, color: UColors.softWhite)),
                            const SizedBox(height: 8),
                            const Text('Their posts will no longer appear in your feed.', style: TextStyle(fontFamily: 'Manrope', fontSize: 13.5, color: UColors.coolGray), textAlign: TextAlign.center),
                            const SizedBox(height: 24),
                            Row(
                              children: [
                                Expanded(child: GestureDetector(onTap: () => Navigator.pop(ctx, false), child: Container(padding: const EdgeInsets.symmetric(vertical: 14), decoration: BoxDecoration(color: UColors.background, borderRadius: BorderRadius.circular(16), border: Border.all(color: UColors.softWhite.withValues(alpha: 0.15))), child: const Text('Cancel', textAlign: TextAlign.center, style: TextStyle(fontFamily: 'Manrope', fontSize: 15, fontWeight: FontWeight.w600, color: UColors.softWhite))))),
                                const SizedBox(width: 12),
                                Expanded(child: GestureDetector(onTap: () => Navigator.pop(ctx, true), child: Container(padding: const EdgeInsets.symmetric(vertical: 14), decoration: BoxDecoration(color: UColors.surface, borderRadius: BorderRadius.circular(16), border: Border.all(color: UColors.brightSun.withValues(alpha: 0.4))), child: const Text('Unfollow', textAlign: TextAlign.center, style: TextStyle(fontFamily: 'Manrope', fontSize: 15, fontWeight: FontWeight.w700, color: UColors.brightSun))))),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                    if (confirm == true) {
                      await UUserRepository.instance.unfollowUser(currentUser.id, targetUser.id);
                      final updatedFollowing = List<String>.from(currentUser.following)..remove(targetUser.id);
                      UserController.instance.updateUserProfile(
                        UUserModel(id: currentUser.id, username: currentUser.username, firstName: currentUser.firstName, lastName: currentUser.lastName, gender: currentUser.gender, dob: currentUser.dob, address: currentUser.address, bio: currentUser.bio, profilePicUrl: currentUser.profilePicUrl, interests: currentUser.interests, following: updatedFollowing, followers: currentUser.followers, savedPosts: currentUser.savedPosts, postCount: currentUser.postCount, followersCount: currentUser.followersCount, followingCount: updatedFollowing.length, createdAt: currentUser.createdAt),
                      );
                    }
                  } else {
                    await UUserRepository.instance.followUser(currentUser.id, targetUser.id);
                    final updatedFollowing = List<String>.from(currentUser.following)..add(targetUser.id);
                    UserController.instance.updateUserProfile(
                      UUserModel(id: currentUser.id, username: currentUser.username, firstName: currentUser.firstName, lastName: currentUser.lastName, gender: currentUser.gender, dob: currentUser.dob, address: currentUser.address, bio: currentUser.bio, profilePicUrl: currentUser.profilePicUrl, interests: currentUser.interests, following: updatedFollowing, followers: currentUser.followers, savedPosts: currentUser.savedPosts, postCount: currentUser.postCount, followersCount: currentUser.followersCount, followingCount: updatedFollowing.length, createdAt: currentUser.createdAt),
                    );
                  }
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                  decoration: BoxDecoration(
                    color: isFollowing ? UColors.background : UColors.brightSun,
                    borderRadius: BorderRadius.circular(18.0),
                    border: isFollowing
                        ? Border.all(color: UColors.brightSun.withValues(alpha: 0.5))
                        : null,
                  ),
                  child: Text(
                    isFollowing ? 'Following' : 'Follow',
                    style: TextStyle(
                      fontFamily: 'Manrope',
                      fontSize: 13.0,
                      fontWeight: FontWeight.w700,
                      color: isFollowing ? UColors.brightSun : UColors.background,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}

typedef ExploreScreen = UExploreScreen;
