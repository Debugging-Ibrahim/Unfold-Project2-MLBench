import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../common/widgets/user_avatar.dart';
import '../../../data/repositories/post_repository.dart';
import '../../../data/repositories/user_repository.dart';
import '../../../utils/constants/colors.dart';
import '../../auth/controllers/user_controller.dart';

/// UPublicProfileScreen: Public profile viewer for other users.
/// Accepts a [user] snapshot for immediate display, then re-fetches
/// the live Firestore document on open so bio/name/avatar are always current.
class UPublicProfileScreen extends StatefulWidget {
  const UPublicProfileScreen({super.key, required this.user});
  final UUserModel user;
  @override
  State<UPublicProfileScreen> createState() => _UPublicProfileScreenState();
}

class _UPublicProfileScreenState extends State<UPublicProfileScreen> {
  /// One-time fetch of the live Firestore user document.
  /// Falls back to the passed snapshot on error so the screen always shows something.
  late Future<UUserModel> _freshUserFuture;

  @override
  void initState() {
    super.initState();
    _freshUserFuture = UUserRepository.instance
        .fetchUserDetails(widget.user.id)
        .then((fetched) => fetched ?? widget.user); // null-safe fallback to snapshot
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: UColors.background,
      body: CustomScrollView(
        slivers: [
          // ── App Bar with Back Button ──
          SliverAppBar(
            expandedHeight: 180,
            pinned: true,
            backgroundColor: UColors.surface,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded, color: UColors.softWhite, size: 20),
              onPressed: () => Get.back(),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [UColors.surface, UColors.background],
                  ),
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: FutureBuilder<UUserModel>(
              future: _freshUserFuture,
              builder: (context, snapshot) {
                // Use fresh data once available; fall back to snapshot while loading
                final user = snapshot.data ?? widget.user;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                  const SizedBox(height: 8),

                  // Avatar — user is a plain final field, not Rx; no Obx needed here
                  UUserAvatar(
                    imagePath: user.profilePicUrl,
                    initials: user.initials,
                    size: 84,
                    borderWidth: 3,
                    borderColor: UColors.brightSun,
                  ),

                  const SizedBox(height: 14),

                  // Name
                  Text(
                    user.fullName.isNotEmpty ? user.fullName : user.username,
                    style: const TextStyle(
                      fontFamily: 'Manrope',
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: UColors.softWhite,
                    ),
                  ),

                  const SizedBox(height: 4),

                  // Handle
                  Text(
                    user.handle,
                    style: const TextStyle(
                      fontFamily: 'Manrope',
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: UColors.brightSun,
                    ),
                  ),

                  if (user.bio.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Text(
                      user.bio,
                      style: const TextStyle(
                        fontFamily: 'Manrope',
                        fontSize: 13.5,
                        color: UColors.coolGray,
                        height: 1.4,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],

                  const SizedBox(height: 20),

                  // Follow / Unfollow Button
                  Obx(() {
                    final currentUser = UserController.instance.user.value;
                    final isFollowing = currentUser.following.contains(user.id);
                    return GestureDetector(
                      onTap: () async {
                        if (isFollowing) {
                          // Show confirmation bottom sheet
                          final confirm = await _showUnfollowSheet(context, user);
                          if (confirm == true) {
                            await UUserRepository.instance.unfollowUser(currentUser.id, user.id);
                            final updated = List<String>.from(currentUser.following)..remove(user.id);
                            UserController.instance.updateUserProfile(
                              UUserModel(
                                id: currentUser.id,
                                username: currentUser.username,
                                firstName: currentUser.firstName,
                                lastName: currentUser.lastName,
                                gender: currentUser.gender,
                                dob: currentUser.dob,
                                address: currentUser.address,
                                bio: currentUser.bio,
                                profilePicUrl: currentUser.profilePicUrl,
                                interests: currentUser.interests,
                                following: updated,
                                followers: currentUser.followers,
                                savedPosts: currentUser.savedPosts,
                                postCount: currentUser.postCount,
                                followersCount: currentUser.followersCount,
                                followingCount: updated.length,
                                createdAt: currentUser.createdAt,
                              ),
                            );
                          }
                        } else {
                          await UUserRepository.instance.followUser(currentUser.id, user.id);
                          final updated = List<String>.from(currentUser.following)..add(user.id);
                          UserController.instance.updateUserProfile(
                            UUserModel(
                              id: currentUser.id,
                              username: currentUser.username,
                              firstName: currentUser.firstName,
                              lastName: currentUser.lastName,
                              gender: currentUser.gender,
                              dob: currentUser.dob,
                              address: currentUser.address,
                              bio: currentUser.bio,
                              profilePicUrl: currentUser.profilePicUrl,
                              interests: currentUser.interests,
                              following: updated,
                              followers: currentUser.followers,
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
                        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                        decoration: BoxDecoration(
                          color: isFollowing ? UColors.background : UColors.brightSun,
                          borderRadius: BorderRadius.circular(24),
                          border: isFollowing
                              ? Border.all(color: UColors.brightSun.withValues(alpha: 0.5))
                              : null,
                        ),
                        child: Text(
                          isFollowing ? 'Following' : 'Follow',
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

                  const SizedBox(height: 32),

                  // Interests chips
                  if (user.interests.isNotEmpty) ...[
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Interests',
                        style: const TextStyle(
                          fontFamily: 'Manrope',
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: UColors.softWhite,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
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
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: UColors.softWhite,
                          ),
                        ),
                      )).toList(),
                    ),
                  ],

                  const SizedBox(height: 40),
                ],
              ),
            );
              },
            ),
          ),

          // ── Post Grid — Live Firestore Stream of this user's posts ──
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
                    stream: UPostRepository.instance.streamUserPosts(widget.user.id),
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

          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 40),
            sliver: StreamBuilder<List<UPostModel>>(
              stream: UPostRepository.instance.streamUserPosts(widget.user.id),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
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
                            // Like count badge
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
                      child: const Text('Cancel', textAlign: TextAlign.center, style: TextStyle(fontFamily: 'Manrope', fontSize: 15, fontWeight: FontWeight.w600, color: UColors.softWhite)),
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
                      child: const Text('Unfollow', textAlign: TextAlign.center, style: TextStyle(fontFamily: 'Manrope', fontSize: 15, fontWeight: FontWeight.w700, color: UColors.brightSun)),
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
