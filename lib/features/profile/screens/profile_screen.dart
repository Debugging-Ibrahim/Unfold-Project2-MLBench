import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../common/widgets/user_avatar.dart';
import '../../../data/repositories/post_repository.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/text_strings.dart';
import '../../auth/controllers/user_controller.dart';
import '../../navigation/controllers/nav_controller.dart';
import '../controllers/profile_controller.dart';
import 'edit_profile_screen.dart';
import 'manage_profile_screen.dart';

/// ProfileScreen: Glassmorphic Bento Grid & Creator Identity (Tab 4 of 4)
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileController());
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: UColors.background, // Big Stone #141D38
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            // Real refresh: reload saved posts (Posts tab uses a live stream — auto-updates)
            await controller.refreshSavedPosts();
          },
          color: UColors.brightSun,
          backgroundColor: UColors.surface,
          child: SingleChildScrollView(
            controller: Get.find<NavController>().tabScrollControllers[3],
            physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
            padding: const EdgeInsets.only(
              top: 12.0,
              bottom: 160.0, // Clearance for floating bottom navbar + account action buttons
            ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── 1. Hero Creator Card (Avatar, Name, Bio, Stats, Actions) ──
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Container(
                  padding: const EdgeInsets.all(20.0),
                  decoration: BoxDecoration(
                    color: UColors.surface, // Blue Slate #222D49
                    borderRadius: BorderRadius.circular(28.0),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.3),
                        blurRadius: 18.0,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // Avatar & Settings Header Row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Dynamic Profile Photo with Bright Sun Ring (88px)
                          Obx(() {
                            final profilePic = UserController.instance.user.value.profilePicUrl;
                            return UUserAvatar(
                              imagePath: profilePic,
                              size: 88.0,
                              borderWidth: 3.0,
                              borderColor: UColors.brightSun,
                            );
                          }),

                          // Settings Icon only (Share removed)
                          GestureDetector(
                            onTap: () => Get.to(() => const UManageProfileScreen()),
                            child: Container(
                              width: 42.0,
                              height: 42.0,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: UColors.background,
                              ),
                              child: const Icon(
                                Iconsax.setting_2,
                                color: UColors.softWhite,
                                size: 18.0,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 14.0),

                      // User Name & Handle (Dynamic from UserController)
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Obx(() {
                          final user = UserController.instance.user.value;
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                user.fullName.isNotEmpty ? user.fullName : user.username,
                                style: textTheme.displaySmall ?? const TextStyle(
                                  fontFamily: 'Boldonse',
                                  fontSize: 26.0,
                                  fontWeight: FontWeight.normal,
                                  color: UColors.softWhite,
                                  letterSpacing: 0.5,
                                ),
                              ),
                              const SizedBox(height: 2.0),
                              Text(
                                user.handle,
                                style: textTheme.titleSmall?.copyWith(color: UColors.brightSun) ?? const TextStyle(
                                  fontFamily: 'Manrope',
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w600,
                                  color: UColors.brightSun,
                                ),
                              ),
                              const SizedBox(height: 10.0),
                              Text(
                                user.bio.isNotEmpty ? user.bio : UTexts.profileBio,
                                style: textTheme.bodyMedium ?? TextStyle(
                                  fontFamily: 'Manrope',
                                  fontSize: 13.0,
                                  fontWeight: FontWeight.w400,
                                  color: UColors.coolGray.withValues(alpha: 0.9),
                                  height: 1.35,
                                ),
                              ),
                            ],
                          );
                        }),
                      ),

                      const SizedBox(height: 18.0),

                      // Dynamic Stats Row (Posts, Followers, Following)
                      Obx(() {
                        final u = UserController.instance.user.value;
                        return Container(
                          padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                          decoration: BoxDecoration(
                            color: UColors.background.withValues(alpha: 0.6),
                            borderRadius: BorderRadius.circular(20.0),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _buildStatColumn('${u.postCount}', UTexts.postsLabel),
                              _buildStatDivider(),
                              _buildStatColumn('${u.followersCount}', UTexts.followers),
                              _buildStatDivider(),
                              _buildStatColumn('${u.followingCount}', UTexts.following),
                            ],
                          ),
                        );
                      }),

                      const SizedBox(height: 16.0),

                      // Edit Profile Button
                      SizedBox(
                        width: double.infinity,
                        height: 48.0,
                        child: ElevatedButton(
                          onPressed: () => Get.to(() => const UEditProfileScreen()),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: UColors.brightSun,
                            foregroundColor: UColors.background,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(24.0),
                            ),
                          ),
                          child: const Text(
                            UTexts.editProfile,
                            style: TextStyle(
                              fontFamily: 'Manrope',
                              fontSize: 14.5,
                              fontWeight: FontWeight.w700,
                              color: UColors.background,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20.0),

              // ── 2. Interest Badges Row ──
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  child: Row(
                    children: [
                      _buildInterestBadge('Photography'),
                      const SizedBox(width: 8.0),
                      _buildInterestBadge('Art'),
                      const SizedBox(width: 8.0),
                      _buildInterestBadge('Travel'),
                      const SizedBox(width: 8.0),
                      _buildInterestBadge('Fitness'),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20.0),

              // ── 3. Media Grid Tab Selector (Posts vs Saved) ──
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Obx(
                  () => Container(
                    height: 48.0,
                    padding: const EdgeInsets.all(4.0),
                    decoration: BoxDecoration(
                      color: UColors.surface, // Blue Slate #222D49
                      borderRadius: BorderRadius.circular(24.0),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () => controller.changeTab(0),
                            child: Container(
                              decoration: BoxDecoration(
                                color: controller.selectedTab.value == 0
                                    ? UColors.brightSun
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(20.0),
                              ),
                              child: Center(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Iconsax.grid_1,
                                      size: 16.0,
                                      color: controller.selectedTab.value == 0
                                          ? UColors.background
                                          : UColors.coolGray,
                                    ),
                                    const SizedBox(width: 6.0),
                                    Text(
                                      'Posts',
                                      style: TextStyle(
                                        fontFamily: 'Manrope',
                                        fontSize: 13.5,
                                        fontWeight: controller.selectedTab.value == 0
                                            ? FontWeight.w700
                                            : FontWeight.w500,
                                        color: controller.selectedTab.value == 0
                                            ? UColors.background
                                            : UColors.softWhite,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () => controller.changeTab(1),
                            child: Container(
                              decoration: BoxDecoration(
                                color: controller.selectedTab.value == 1
                                    ? UColors.brightSun
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(20.0),
                              ),
                              child: Center(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Iconsax.archive_1,
                                      size: 16.0,
                                      color: controller.selectedTab.value == 1
                                          ? UColors.background
                                          : UColors.coolGray,
                                    ),
                                    const SizedBox(width: 6.0),
                                    Text(
                                      'Saved',
                                      style: TextStyle(
                                        fontFamily: 'Manrope',
                                        fontSize: 13.5,
                                        fontWeight: controller.selectedTab.value == 1
                                            ? FontWeight.w700
                                            : FontWeight.w500,
                                        color: controller.selectedTab.value == 1
                                            ? UColors.background
                                            : UColors.softWhite,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12.0),

              // ── Category Filter Chips (Posts tab only) ──
              Obx(() {
                if (controller.selectedTab.value != 0) return const SizedBox.shrink();
                return SizedBox(
                  height: 38,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: controller.postCategories.length,
                    itemBuilder: (context, i) {
                      final cat = controller.postCategories[i];
                      return Obx(() {
                        final sel = controller.selectedPostFilter.value == cat;
                        return GestureDetector(
                          onTap: () => controller.selectPostFilter(cat),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            margin: const EdgeInsets.only(right: 8),
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: sel ? UColors.brightSun : UColors.surface,
                              borderRadius: BorderRadius.circular(20),
                              border: sel ? null : Border.all(color: UColors.softWhite.withValues(alpha: 0.1)),
                            ),
                            child: Text(cat, style: TextStyle(fontFamily: 'Manrope', fontSize: 12.5, fontWeight: sel ? FontWeight.w700 : FontWeight.w500, color: sel ? UColors.background : UColors.softWhite)),
                          ),
                        );
                      });
                    },
                  ),
                );
              }),

                           // ── 4. Live Firestore Photo Grid ──
              // ── Issue C fix: IndexedStack keeps BOTH tab children permanently mounted. ──
              // Previously: Obx() { if (tab==0) StreamBuilder(...) else Saved() }
              //   → switching tabs destroyed the StreamBuilder, forcing re-subscription
              //   → new subscription starts at ConnectionState.waiting → blank → data arrives (flash)
              // Now: IndexedStack(index: tab) keeps both children alive and subscribed.
              //   → switching from Saved→Posts shows the Posts grid instantly from cached stream data
              //   → no re-subscription, no waiting state, no blank gap ever shown
              Builder(builder: (context) {
                final uid = UserController.instance.user.value.id;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Obx(() {
                    // IndexedStack index drives which tab is VISIBLE — not which is mounted
                    final tab = controller.selectedTab.value;
                    return IndexedStack(
                      index: tab,
                      children: [
                        // ── index 0: Posts Tab — bare StreamBuilder, no Obx wrapper needed ──
                        // StreamBuilder manages its own reactivity via the stream subscription.
                        // selectedPostFilter filtering is reactive via an inner Obx inside builder.
                        StreamBuilder<List<UPostModel>>(
                          stream: UPostRepository.instance.streamUserPosts(uid),
                          builder: (context, snapshot) {
                            if (snapshot.connectionState == ConnectionState.waiting && !snapshot.hasData) {
                              return const Center(child: Padding(
                                padding: EdgeInsets.symmetric(vertical: 40),
                                child: CircularProgressIndicator(color: UColors.brightSun),
                              ));
                            }
                            final allPosts = snapshot.data ?? [];
                            // Wrap only the filter-dependent content in Obx so selectedPostFilter
                            // changes rebuild just this subtree — selectedPostFilter.value is read
                            // directly inside this Obx closure, so GetX tracks it correctly.
                            return Obx(() {
                              final posts = controller.selectedPostFilter.value == 'All'
                                  ? allPosts
                                  : allPosts.where((p) => p.category == controller.selectedPostFilter.value).toList();
                              if (posts.isEmpty) {
                                return Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 40),
                                  child: Center(child: Column(
                                    children: [
                                      const Icon(Iconsax.gallery, color: UColors.coolGray, size: 44),
                                      const SizedBox(height: 12),
                                      const Text('No posts yet', style: TextStyle(fontFamily: 'Manrope', color: UColors.softWhite, fontSize: 15, fontWeight: FontWeight.w600)),
                                      const SizedBox(height: 4),
                                      Text('Share your first moment!', style: TextStyle(fontFamily: 'Manrope', color: UColors.coolGray.withValues(alpha: 0.7), fontSize: 13)),
                                    ],
                                  )),
                                );
                              }
                              return GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 3, crossAxisSpacing: 8.0, mainAxisSpacing: 8.0, childAspectRatio: 1.0,
                                ),
                                itemCount: posts.length,
                                itemBuilder: (context, index) {
                                  final post = posts[index];
                                  return ClipRRect(
                                    borderRadius: BorderRadius.circular(14.0),
                                    child: Stack(fit: StackFit.expand, children: [
                                      Image.network(post.imageUrl, fit: BoxFit.cover,
                                        errorBuilder: (_, __, ___) => Container(color: UColors.surface, child: const Icon(Iconsax.gallery, color: UColors.coolGray)),
                                      ),
                                      Positioned(bottom: 6, right: 6,
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                          decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.65), borderRadius: BorderRadius.circular(8)),
                                          child: Row(children: [
                                            const Icon(Iconsax.heart5, size: 10, color: UColors.warmCoral),
                                            const SizedBox(width: 3),
                                            Text('${post.likesCount}', style: const TextStyle(fontFamily: 'Manrope', fontSize: 9.5, fontWeight: FontWeight.w600, color: UColors.softWhite)),
                                          ]),
                                        ),
                                      ),
                                    ]),
                                  );
                                },
                              );
                            });
                          },
                        ),

                        // ── index 1: Saved Tab — Obx over controller.savedPosts RxList ──
                        Obx(() {
                          if (controller.isLoadingSaved.value) {
                            return const Center(child: Padding(
                              padding: EdgeInsets.symmetric(vertical: 40),
                              child: CircularProgressIndicator(color: UColors.brightSun),
                            ));
                          }
                          final saved = controller.savedPosts;
                          if (saved.isEmpty) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 40),
                              child: Center(child: Column(
                                children: [
                                  const Icon(Iconsax.save_2, color: UColors.coolGray, size: 44),
                                  const SizedBox(height: 12),
                                  const Text('No saved posts', style: TextStyle(fontFamily: 'Manrope', color: UColors.softWhite, fontSize: 15, fontWeight: FontWeight.w600)),
                                  const SizedBox(height: 4),
                                  Text('Posts you save will appear here.', style: TextStyle(fontFamily: 'Manrope', color: UColors.coolGray.withValues(alpha: 0.7), fontSize: 13)),
                                ],
                              )),
                            );
                          }
                          return GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3, crossAxisSpacing: 8.0, mainAxisSpacing: 8.0, childAspectRatio: 1.0,
                            ),
                            itemCount: saved.length,
                            itemBuilder: (context, index) {
                              final post = saved[index];
                              return ClipRRect(
                                borderRadius: BorderRadius.circular(14.0),
                                child: Image.network(post.imageUrl, fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => Container(color: UColors.surface, child: const Icon(Iconsax.gallery, color: UColors.coolGray)),
                                ),
                              );
                            },
                          );
                        }),
                      ],
                    );
                  }),
                );
              }),

              const SizedBox(height: 32.0),

              // ── 5. Account Actions (Logout, Delete Account) ──
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  children: [
                    // Logout Button
                    GestureDetector(
                      onTap: () async {
                        final confirm = await showDialog<bool>(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            backgroundColor: UColors.surface,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                            title: const Text('Log Out', style: TextStyle(fontFamily: 'Manrope', fontWeight: FontWeight.w800, color: UColors.softWhite)),
                            content: const Text('Are you sure you want to log out of your account?', style: TextStyle(fontFamily: 'Manrope', color: UColors.coolGray)),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(ctx, false),
                                child: const Text('Cancel', style: TextStyle(fontFamily: 'Manrope', color: UColors.coolGray)),
                              ),
                              TextButton(
                                onPressed: () => Navigator.pop(ctx, true),
                                child: const Text('Log Out', style: TextStyle(fontFamily: 'Manrope', fontWeight: FontWeight.w700, color: UColors.brightSun)),
                              ),
                            ],
                          ),
                        );
                        if (confirm == true) {
                          controller.logout();
                        }
                      },
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 16.0),
                        decoration: BoxDecoration(
                          color: UColors.surface,
                          borderRadius: BorderRadius.circular(20.0),
                          border: Border.all(color: UColors.softWhite.withValues(alpha: 0.12)),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Iconsax.logout, color: UColors.softWhite, size: 20),
                            SizedBox(width: 10),
                            Text('Log Out', style: TextStyle(fontFamily: 'Manrope', fontSize: 15.0, fontWeight: FontWeight.w700, color: UColors.softWhite)),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 12.0),

                    // Delete Account Button
                    GestureDetector(
                      onTap: () async {
                        final confirm = await showDialog<bool>(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            backgroundColor: UColors.surface,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                            title: const Text('Delete Account?', style: TextStyle(fontFamily: 'Manrope', fontWeight: FontWeight.w800, color: UColors.softWhite)),
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('This action is permanent and cannot be undone.', style: TextStyle(fontFamily: 'Manrope', color: UColors.coolGray, height: 1.4)),
                                const SizedBox(height: 12),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                  decoration: BoxDecoration(
                                    color: UColors.background,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(color: UColors.brightSun.withValues(alpha: 0.2)),
                                  ),
                                  child: const Text('All your posts, followers, and profile data will be permanently removed.', style: TextStyle(fontFamily: 'Manrope', fontSize: 12.5, color: UColors.coolGray, height: 1.4)),
                                ),
                              ],
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(ctx, false),
                                child: const Text('Keep Account', style: TextStyle(fontFamily: 'Manrope', fontWeight: FontWeight.w600, color: UColors.brightSun)),
                              ),
                              TextButton(
                                onPressed: () => Navigator.pop(ctx, true),
                                child: const Text('Delete', style: TextStyle(fontFamily: 'Manrope', fontWeight: FontWeight.w700, color: UColors.dustyBlue)),
                              ),
                            ],
                          ),
                        );
                        if (confirm == true) {
                          controller.deleteAccount();
                        }
                      },
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 16.0),
                        decoration: BoxDecoration(
                          color: UColors.background,
                          borderRadius: BorderRadius.circular(20.0),
                          border: Border.all(color: UColors.dustyBlue.withValues(alpha: 0.35)),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Iconsax.trash, color: UColors.dustyBlue, size: 20),
                            SizedBox(width: 10),
                            Text('Delete Account', style: TextStyle(fontFamily: 'Manrope', fontSize: 15.0, fontWeight: FontWeight.w700, color: UColors.dustyBlue)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28.0),
            ],
          ),
        ),
      ),
    ),
  );
  }

  /// Stat Column Helper
  Widget _buildStatColumn(String count, String label) {
    return Column(
      children: [
        Text(
          count,
          style: const TextStyle(
            fontFamily: 'Manrope',
            fontSize: 16.0,
            fontWeight: FontWeight.w800,
            color: UColors.softWhite,
          ),
        ),
        const SizedBox(height: 2.0),
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Manrope',
            fontSize: 11.5,
            fontWeight: FontWeight.w500,
            color: UColors.coolGray,
          ),
        ),
      ],
    );
  }

  Widget _buildStatDivider() {
    return Container(
      width: 1.0,
      height: 24.0,
      color: UColors.softWhite.withValues(alpha: 0.15),
    );
  }

  /// Interest Pill Badge Helper
  Widget _buildInterestBadge(String title) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 6.0),
      decoration: BoxDecoration(
        color: UColors.surface, // Blue Slate #222D49
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: UColors.brightSun.withValues(alpha: 0.3),
          width: 1.0,
        ),
      ),
      child: Text(
        '#$title',
        style: const TextStyle(
          fontFamily: 'Manrope',
          fontSize: 12.0,
          fontWeight: FontWeight.w600,
          color: UColors.brightSun,
        ),
      ),
    );
  }
}
