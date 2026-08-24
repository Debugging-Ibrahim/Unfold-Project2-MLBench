import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../common/widgets/user_avatar.dart';
import '../../../data/repositories/post_repository.dart';
import '../../../data/repositories/user_repository.dart';
import '../../../utils/constants/colors.dart';
import '../../auth/controllers/user_controller.dart';
import '../controllers/public_profile_controller.dart';

/// UPublicProfileScreen: StatelessWidget public profile viewer.
///
/// All state (live user data) lives in [PublicProfileController], tagged per [userId].
/// Issue F: Refined UI — stat row, card-based header, strong type hierarchy, no gradients.
class UPublicProfileScreen extends StatelessWidget {
  const UPublicProfileScreen({super.key, required this.userId});

  final String userId;

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PublicProfileController>(tag: userId);

    return Scaffold(
      backgroundColor: UColors.background,
      body: CustomScrollView(
        slivers: [
          // ── App Bar ──
          SliverAppBar(
            pinned: true,
            backgroundColor: UColors.surface,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded, color: UColors.softWhite, size: 20),
              onPressed: () => Get.back(),
            ),
            title: Obx(() => Text(
              controller.liveUser.value.handle,
              style: const TextStyle(
                fontFamily: 'Manrope',
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: UColors.softWhite,
              ),
            )),
          ),

          // ── Profile Header ──
          SliverToBoxAdapter(
            child: Obx(() {
              final user = controller.liveUser.value;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),

                  // ── Identity Card (Avatar + Name + Bio + Stats + Follow) ──
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24.0),
                      decoration: BoxDecoration(
                        color: UColors.surface,
                        borderRadius: BorderRadius.circular(28.0),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.28),
                            blurRadius: 18,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // Avatar
                          UUserAvatar(
                            imagePath: user.profilePicUrl,
                            initials: user.initials,
                            size: 96,
                            borderWidth: 3,
                            borderColor: UColors.brightSun,
                          ),
                          const SizedBox(height: 16),

                          // Full Name
                          Text(
                            user.fullName.isNotEmpty ? user.fullName : user.username,
                            style: const TextStyle(
                              fontFamily: 'Manrope',
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                              color: UColors.softWhite,
                              letterSpacing: -0.3,
                            ),
                          ),
                          const SizedBox(height: 4),

                          // Handle
                          Text(
                            user.handle,
                            style: const TextStyle(
                              fontFamily: 'Manrope',
                              fontSize: 13.5,
                              fontWeight: FontWeight.w600,
                              color: UColors.brightSun,
                            ),
                          ),

                          if (user.bio.isNotEmpty) ...[
                            const SizedBox(height: 12),
                            Text(
                              user.bio,
                              style: const TextStyle(
                                fontFamily: 'Manrope',
                                fontSize: 13.5,
                                color: UColors.coolGray,
                                height: 1.5,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],

                          const SizedBox(height: 20),

                          // ── Stat Row: Posts / Followers / Following ──
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              _statCell('Posts', '${user.postCount}'),
                              _statDivider(),
                              _statCell('Followers', '${user.followersCount}'),
                              _statDivider(),
                              _statCell('Following', '${user.followingCount}'),
                            ],
                          ),

                          const SizedBox(height: 20),

                          // ── Follow / Unfollow — full-width pill button ──
                          Obx(() {
                            final currentUser = UserController.instance.user.value;
                            final targetUser = controller.liveUser.value;
                            final isFollowing = currentUser.following.contains(targetUser.id);

                            return GestureDetector(
                              onTap: () async {
                                if (isFollowing) {
                                  final confirm = await _showUnfollowSheet(context, targetUser);
                                  if (confirm == true) {
                                    await UUserRepository.instance.unfollowUser(currentUser.id, targetUser.id);
                                    final updated = List<String>.from(currentUser.following)..remove(targetUser.id);
                                    UserController.instance.updateUserProfile(
                                      UUserModel(
                                        id: currentUser.id, username: currentUser.username,
                                        firstName: currentUser.firstName, lastName: currentUser.lastName,
                                        gender: currentUser.gender, dob: currentUser.dob,
                                        address: currentUser.address, bio: currentUser.bio,
                                        profilePicUrl: currentUser.profilePicUrl,
                                        interests: currentUser.interests,
                                        following: updated, followers: currentUser.followers,
                                        savedPosts: currentUser.savedPosts,
                                        postCount: currentUser.postCount,
                                        followersCount: currentUser.followersCount,
                                        followingCount: updated.length,
                                        createdAt: currentUser.createdAt,
                                      ),
                                    );
                                  }
                                } else {
                                  await UUserRepository.instance.followUser(currentUser.id, targetUser.id);
                                  final updated = List<String>.from(currentUser.following)..add(targetUser.id);
                                  UserController.instance.updateUserProfile(
                                    UUserModel(
                                      id: currentUser.id, username: currentUser.username,
                                      firstName: currentUser.firstName, lastName: currentUser.lastName,
                                      gender: currentUser.gender, dob: currentUser.dob,
                                      address: currentUser.address, bio: currentUser.bio,
                                      profilePicUrl: currentUser.profilePicUrl,
                                      interests: currentUser.interests,
                                      following: updated, followers: currentUser.followers,
                                      savedPosts: currentUser.savedPosts,
                                      postCount: currentUser.postCount,
                                      followersCount: currentUser.followersCount,
                                      followingCount: updated.length,
                                      createdAt: currentUser.createdAt,
                                    ),
                                  );
                                }
                              },
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(vertical: 14),
                                decoration: BoxDecoration(
                                  color: isFollowing ? Colors.transparent : UColors.brightSun,
                                  borderRadius: BorderRadius.circular(24),
                                  border: isFollowing
                                      ? Border.all(color: UColors.brightSun.withValues(alpha: 0.45), width: 1.5)
                                      : null,
                                ),
                                child: Text(
                                  isFollowing ? 'Following' : 'Follow',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontFamily: 'Manrope',
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                    color: isFollowing ? UColors.brightSun : UColors.background,
                                  ),
                                ),
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  ),

                  // ── Interests Chips (below card) ──
                  if (user.interests.isNotEmpty) ...[
                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Text(
                        'Interests',
                        style: const TextStyle(
                          fontFamily: 'Manrope',
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: UColors.softWhite,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: user.interests.map((interest) => Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: UColors.surface,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: UColors.brightSun.withValues(alpha: 0.25)),
                          ),
                          child: Text(
                            interest,
                            style: const TextStyle(
                              fontFamily: 'Manrope',
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: UColors.softWhite,
                            ),
                          ),
                        )).toList(),
                      ),
                    ),
                  ],

                  const SizedBox(height: 28),
                ],
              );
            }),
          ),

          // ── Post Grid Header ──
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
              child: Row(
                children: [
                  const Text(
                    'Posts',
                    style: TextStyle(
                      fontFamily: 'Manrope',
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: UColors.softWhite,
                    ),
                  ),
                  const SizedBox(width: 8),
                  StreamBuilder<List<UPostModel>>(
                    stream: UPostRepository.instance.streamUserPosts(userId),
                    builder: (context, snapshot) {
                      final count = snapshot.data?.length ?? 0;
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: UColors.brightSun.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          '$count',
                          style: const TextStyle(
                            fontFamily: 'Manrope',
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: UColors.brightSun,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),

          // ── Post Grid — Live Firestore Stream ──
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 40),
            sliver: StreamBuilder<List<UPostModel>>(
              stream: UPostRepository.instance.streamUserPosts(userId),
              builder: (context, snapshot) {
                // ── Issue A fix: explicit error branch ──
                // Previously: hasError=true flowed to `data ?? []` → empty → "No posts yet" (wrong)
                // Now: error is surfaced visibly and logged for diagnosis
                if (snapshot.hasError) {
                  debugPrint('[PublicProfile] streamUserPosts error for uid=$userId: ${snapshot.error}');
                  return const SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 40),
                      child: Center(
                        child: Column(
                          children: [
                            Icon(Iconsax.warning_2, color: UColors.warmCoral, size: 40),
                            SizedBox(height: 10),
                            Text(
                              'Could not load posts',
                              style: TextStyle(fontFamily: 'Manrope', color: UColors.coolGray, fontSize: 14),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }
                if (snapshot.connectionState == ConnectionState.waiting && !snapshot.hasData) {
                  return const SliverToBoxAdapter(
                    child: Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 40),
                        child: CircularProgressIndicator(color: UColors.brightSun),
                      ),
                    ),
                  );
                }
                final posts = snapshot.data ?? [];
                if (posts.isEmpty) {
                  return const SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 40),
                      child: Center(
                        child: Column(
                          children: [
                            Icon(Iconsax.gallery, color: UColors.coolGray, size: 44),
                            SizedBox(height: 12),
                            Text(
                              'No posts yet',
                              style: TextStyle(
                                fontFamily: 'Manrope',
                                color: UColors.softWhite,
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }
                return SliverGrid(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final post = posts[index];
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            Image.network(
                              post.imageUrl,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Container(
                                color: UColors.surface,
                                child: const Icon(Iconsax.gallery, color: UColors.coolGray),
                              ),
                            ),
                            Positioned(
                              bottom: 6,
                              right: 6,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 0.65),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(Iconsax.heart5, size: 10, color: UColors.warmCoral),
                                    const SizedBox(width: 3),
                                    Text(
                                      '${post.likesCount}',
                                      style: const TextStyle(
                                        fontFamily: 'Manrope',
                                        fontSize: 9.5,
                                        fontWeight: FontWeight.w600,
                                        color: UColors.softWhite,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                    childCount: posts.length,
                  ),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    childAspectRatio: 1.0,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // ── Stat cell widget (matches own-profile stat card style) ──
  static Widget _statCell(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontFamily: 'Manrope',
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: UColors.softWhite,
          ),
        ),
        const SizedBox(height: 2),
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

  static Widget _statDivider() {
    return Container(
      width: 1,
      height: 32,
      color: UColors.coolGray.withValues(alpha: 0.2),
    );
  }

  /// Shows unfollow confirmation bottom sheet.
  Future<bool?> _showUnfollowSheet(BuildContext context, UUserModel user) {
    return showModalBottomSheet<bool>(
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
          children: [
            Container(
              width: 40, height: 4,
              decoration: BoxDecoration(
                color: UColors.coolGray.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            UUserAvatar(
              imagePath: user.profilePicUrl,
              initials: user.initials,
              size: 56,
              borderWidth: 2,
              borderColor: UColors.brightSun,
            ),
            const SizedBox(height: 12),
            Text(
              'Unfollow ${user.handle}?',
              style: const TextStyle(
                fontFamily: 'Manrope',
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: UColors.softWhite,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Their posts will no longer appear in your feed.',
              style: TextStyle(fontFamily: 'Manrope', fontSize: 13.5, color: UColors.coolGray),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => Navigator.pop(ctx, false),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                        color: UColors.background,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: UColors.softWhite.withValues(alpha: 0.15)),
                      ),
                      child: const Text('Cancel', textAlign: TextAlign.center,
                        style: TextStyle(fontFamily: 'Manrope', fontSize: 15, fontWeight: FontWeight.w600, color: UColors.softWhite)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: GestureDetector(
                    onTap: () => Navigator.pop(ctx, true),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                        color: UColors.surface,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: UColors.brightSun.withValues(alpha: 0.4)),
                      ),
                      child: const Text('Unfollow', textAlign: TextAlign.center,
                        style: TextStyle(fontFamily: 'Manrope', fontSize: 15, fontWeight: FontWeight.w700, color: UColors.brightSun)),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
