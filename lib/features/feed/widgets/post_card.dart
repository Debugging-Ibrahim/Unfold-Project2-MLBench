import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../common/widgets/user_avatar.dart';
import '../../../data/repositories/user_repository.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/image_strings.dart';
import '../../../utils/popups/snackbars.dart';
import '../../explore/controllers/public_profile_controller.dart';
import '../../explore/screens/public_profile_screen.dart';
import 'comment_modal_sheet.dart';
import '../controllers/post_card_controller.dart';

/// Data model passed into each [UPostCard].
class UPostData {
  final String id;
  final String authorId; // Firestore uid of the post author — used for avatar tap → public profile
  final String userName;
  final String userHandle;
  final String userAvatar;
  final String timeAgo;
  final String postImage;
  final String caption;
  final String likesCount;
  final String commentsCount;
  final bool initialIsLiked;
  final bool initialIsSaved;

  const UPostData({
    required this.id,
    this.authorId = '', // optional with default '' for seeded/local posts
    required this.userName,
    required this.userHandle,
    required this.userAvatar,
    required this.timeAgo,
    required this.postImage,
    required this.caption,
    required this.likesCount,
    required this.commentsCount,
    this.initialIsLiked = false,
    this.initialIsSaved = false,
  });
}

/// UPostCard: Stateless post card widget.
///
/// All mutable state (like/save/count) is owned by [PostCardController], tagged per [post.id].
/// Using StatelessWidget + Obx complies with the project's GetX-only state rule.
///
/// Issue D fix: was a StatefulWidget with 3× setState calls — no AnimationController or
/// TickerProviderStateMixin justification existed. Converted to StatelessWidget + GetX controller.
class UPostCard extends StatelessWidget {
  const UPostCard({super.key, this.post});

  final UPostData? post;

  @override
  Widget build(BuildContext context) {
    final postData = post ??
        const UPostData(
          id: 'default',
          userName: 'Aria Kaur',
          userHandle: '@aria.kaur',
          userAvatar: UImages.onBoardingOrbitAvatar1,
          timeAgo: '2 min ago',
          postImage: UImages.feedAdrian,
          caption: 'Chasing light at golden hour ✨',
          likesCount: '72.4k',
          commentsCount: '9.1k',
        );

    // Put a new controller per post (tagged by id) — Get.put is idempotent
    // if this card is already mounted; it returns the existing instance.
    final ctrl = Get.put(
      PostCardController(
        postId: postData.id,
        initialIsLiked: postData.initialIsLiked,
        initialIsSaved: postData.initialIsSaved,
        initialLikesCount: PostCardController.parseCount(postData.likesCount),
        initialCommentsCount: PostCardController.parseCount(postData.commentsCount),
      ),
      tag: postData.id,
    );

    return Container(
      decoration: BoxDecoration(
        color: UColors.surface,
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
          // ── 1. Poster Header Row ──
          Padding(
            padding: const EdgeInsets.all(14.0),
            child: Row(
              children: [
                // Avatar — tappable → author's public profile
                GestureDetector(
                  onTap: postData.authorId.isNotEmpty
                      ? () => _openPublicProfile(postData)
                      : null,
                  child: UUserAvatar(
                    imagePath: postData.userAvatar,
                    size: 38.0,
                    borderWidth: 2.0,
                    showBorder: true,
                  ),
                ),
                const SizedBox(width: 10.0),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        postData.userName,
                        style: const TextStyle(
                          fontFamily: 'Manrope',
                          fontSize: 15.0,
                          fontWeight: FontWeight.w700,
                          color: UColors.softWhite,
                        ),
                      ),
                      const SizedBox(height: 2.0),
                      Text(
                        '${postData.userHandle} · ${postData.timeAgo}',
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
                IconButton(
                  onPressed: () => _showPostOptions(context, postData),
                  icon: const Icon(Icons.more_horiz_rounded, color: UColors.coolGray, size: 24.0),
                ),
              ],
            ),
          ),

          // ── 2. Full-Width Post Image (Double Tap to Like) ──
          GestureDetector(
            onDoubleTap: () {
              HapticFeedback.mediumImpact();
              if (!ctrl.isLiked.value) {
                ctrl.toggleLike();
              }
            },
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16.0),
              child: AspectRatio(
                aspectRatio: 1.0,
                child: postData.postImage.startsWith('http://') || postData.postImage.startsWith('https://')
                    ? Image.network(
                        postData.postImage,
                        fit: BoxFit.cover,
                        gaplessPlayback: true,
                        errorBuilder: (_, __, ___) => Container(
                          color: UColors.background,
                          child: const Center(child: Icon(Iconsax.image, color: UColors.coolGray, size: 40)),
                        ),
                      )
                    : postData.postImage.startsWith('assets/')
                        ? Image.asset(
                            postData.postImage,
                            fit: BoxFit.cover,
                            gaplessPlayback: true,
                            errorBuilder: (_, __, ___) => Container(
                              color: UColors.background,
                              child: const Center(child: Icon(Iconsax.image, color: UColors.coolGray, size: 40)),
                            ),
                          )
                        : Image.file(
                            File(postData.postImage),
                            fit: BoxFit.cover,
                            gaplessPlayback: true,
                            errorBuilder: (_, __, ___) => Container(
                              color: UColors.background,
                              child: const Center(child: Icon(Iconsax.image, color: UColors.coolGray, size: 40)),
                            ),
                          ),
              ),
            ),
          ),

          // ── 3. Caption ──
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
            child: RichText(
              text: TextSpan(
                style: const TextStyle(
                  fontFamily: 'Manrope',
                  fontSize: 13.5,
                  height: 1.35,
                  color: UColors.softWhite,
                ),
                children: [
                  TextSpan(
                    text: '${postData.userHandle} ',
                    style: const TextStyle(fontWeight: FontWeight.w700, color: UColors.coolGray),
                  ),
                  TextSpan(text: postData.caption),
                ],
              ),
            ),
          ),

          // ── 4. Action Row (Like / Comment / Save) — all Rx, no setState ──
          Padding(
            padding: const EdgeInsets.only(left: 14.0, right: 14.0, bottom: 14.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Like Button
                Obx(() => GestureDetector(
                  onTap: ctrl.toggleLike,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 8.0),
                    decoration: BoxDecoration(
                      color: ctrl.isLiked.value
                          ? UColors.warmCoral.withValues(alpha: 0.18)
                          : UColors.background.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          ctrl.isLiked.value ? Iconsax.heart5 : Iconsax.heart,
                          size: 22.0,
                          color: ctrl.isLiked.value ? UColors.warmCoral : UColors.softWhite,
                        ),
                        const SizedBox(width: 6.0),
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 200),
                          transitionBuilder: (child, animation) => SlideTransition(
                            position: Tween<Offset>(begin: const Offset(0, 0.5), end: Offset.zero).animate(animation),
                            child: FadeTransition(opacity: animation, child: child),
                          ),
                          child: Text(
                            PostCardController.formatCount(ctrl.likesCount.value),
                            key: ValueKey(ctrl.likesCount.value),
                            style: TextStyle(
                              fontFamily: 'Manrope',
                              fontSize: 13.0,
                              fontWeight: FontWeight.w600,
                              color: ctrl.isLiked.value ? UColors.warmCoral : UColors.softWhite,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                )),

                // Comment Button
                Obx(() => GestureDetector(
                  onTap: () {
                    UCommentModalSheet.show(context, postData, onCommentPosted: ctrl.incrementComments);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 8.0),
                    decoration: BoxDecoration(
                      color: UColors.background.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                    child: Row(
                      children: [
                        const Icon(Iconsax.message, size: 22.0, color: UColors.softWhite),
                        const SizedBox(width: 6.0),
                        Text(
                          PostCardController.formatCount(ctrl.commentsCount.value),
                          style: const TextStyle(
                            fontFamily: 'Manrope',
                            fontSize: 13.0,
                            fontWeight: FontWeight.w600,
                            color: UColors.softWhite,
                          ),
                        ),
                      ],
                    ),
                  ),
                )),

                // Save Button
                Obx(() => GestureDetector(
                  onTap: ctrl.toggleSave,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 8.0),
                    decoration: BoxDecoration(
                      color: ctrl.isSaved.value
                          ? UColors.brightSun.withValues(alpha: 0.18)
                          : UColors.background.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                    child: Icon(
                      ctrl.isSaved.value ? Iconsax.archive_15 : Iconsax.archive_1,
                      size: 22.0,
                      color: ctrl.isSaved.value ? UColors.brightSun : UColors.softWhite,
                    ),
                  ),
                )),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Shows a themed bottom-sheet menu with post actions.
  void _showPostOptions(BuildContext context, UPostData post) {
    showModalBottomSheet(
      context: context,
      backgroundColor: UColors.surface,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Container(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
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
            const SizedBox(height: 16),
            _optionTile(ctx, Icons.flag_rounded, 'Report Post',
                () => USnackbars.showInfo(title: 'Reported', message: 'Thanks for the feedback.')),
            _optionTile(ctx, Icons.link_rounded, 'Copy Link',
                () => USnackbars.showSuccess(title: 'Link Copied', message: 'Post link copied to clipboard.')),
            _optionTile(ctx, Icons.share_rounded, 'Share',
                () => USnackbars.showSuccess(title: 'Share', message: 'Share sheet opened.')),
            _optionTile(ctx, Icons.do_not_disturb_on_rounded, 'Not Interested',
                () => USnackbars.showInfo(title: 'Got it', message: 'You will see fewer posts like this.')),
          ],
        ),
      ),
    );
  }

  Widget _optionTile(BuildContext ctx, IconData icon, String label, VoidCallback onTap) {
    return ListTile(
      onTap: () {
        Navigator.pop(ctx);
        onTap();
      },
      leading: Icon(icon, color: UColors.softWhite, size: 22),
      title: Text(label, style: const TextStyle(fontFamily: 'Manrope', fontSize: 14.5, fontWeight: FontWeight.w600, color: UColors.softWhite)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 4),
    );
  }

  /// Navigate to the post author's public profile screen.
  void _openPublicProfile(UPostData post) {
    if (post.authorId.isEmpty) return;
    if (!Get.isRegistered<PublicProfileController>(tag: post.authorId)) {
      final initialUser = UUserModel(
        id: post.authorId,
        username: post.userHandle.replaceAll('@', ''),
        firstName: post.userName,
        lastName: '',
        gender: '',
        dob: '',
        profilePicUrl: post.userAvatar,
        createdAt: '',
      );
      Get.put(
        PublicProfileController(userId: post.authorId, snapshot: initialUser),
        tag: post.authorId,
      );
    }
    Get.to(
      () => UPublicProfileScreen(userId: post.authorId),
      transition: Transition.rightToLeft,
    );
  }
}

typedef PostCard = UPostCard;
