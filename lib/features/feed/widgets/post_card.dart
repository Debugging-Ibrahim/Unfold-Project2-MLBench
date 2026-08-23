import 'dart:io';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../../data/repositories/post_repository.dart';
import '../../../data/repositories/user_repository.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/image_strings.dart';
import '../../../utils/popups/snackbars.dart';
import '../../auth/controllers/user_controller.dart';
import 'comment_modal_sheet.dart';

class UPostData {
  final String id;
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

/// UPostCard: Reusable post card widget supporting dynamic UPostData.
class UPostCard extends StatefulWidget {
  const UPostCard({
    super.key,
    this.post,
  });

  final UPostData? post;

  @override
  State<UPostCard> createState() => _UPostCardState();
}

class _UPostCardState extends State<UPostCard> {
  late bool isLiked;
  late bool isSaved;
  late int _likesCount;
  late int _commentsCount;

  @override
  void initState() {
    super.initState();
    isLiked = widget.post?.initialIsLiked ?? false;
    isSaved = widget.post?.initialIsSaved ?? false;
    _likesCount = _parseCount(widget.post?.likesCount ?? '0');
    _commentsCount = _parseCount(widget.post?.commentsCount ?? '0');
  }

  /// Parses abbreviated like counts such as '72.4k' or '1.2M' into an integer.
  int _parseCount(String raw) {
    final s = raw.trim().toLowerCase();
    if (s.isEmpty) return 0;
    if (s.endsWith('k')) {
      return ((double.tryParse(s.replaceAll('k', '')) ?? 0) * 1000).round();
    } else if (s.endsWith('m')) {
      return ((double.tryParse(s.replaceAll('m', '')) ?? 0) * 1000000).round();
    }
    return int.tryParse(s) ?? 0;
  }

  /// Formats count back to abbreviated string for display.
  String _formatCount(int count) {
    if (count >= 1000000) return '${(count / 1000000).toStringAsFixed(1)}M';
    if (count >= 1000) return '${(count / 1000).toStringAsFixed(1)}k';
    return count.toString();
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
      builder: (ctx) {
        return Container(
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
              _optionTile(ctx, Icons.flag_rounded, 'Report Post', () => USnackbars.showInfo(title: 'Reported', message: 'Thanks for the feedback.')),
              _optionTile(ctx, Icons.link_rounded, 'Copy Link', () => USnackbars.showSuccess(title: 'Link Copied', message: 'Post link copied to clipboard.')),
              _optionTile(ctx, Icons.share_rounded, 'Share', () => USnackbars.showSuccess(title: 'Share', message: 'Share sheet opened.')),
              _optionTile(ctx, Icons.do_not_disturb_on_rounded, 'Not Interested', () => USnackbars.showInfo(title: 'Got it', message: 'You will see fewer posts like this.')),
            ],
          ),
        );
      },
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

  @override
  Widget build(BuildContext context) {
    final post = widget.post ??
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
                      post.userAvatar,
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
                      Text(
                        post.userName,
                        style: const TextStyle(
                          fontFamily: 'Manrope',
                          fontSize: 15.0,
                          fontWeight: FontWeight.w700,
                          color: UColors.softWhite,
                        ),
                      ),
                      const SizedBox(height: 2.0),
                      Text(
                        '${post.userHandle} · ${post.timeAgo}',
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
                  onPressed: () => _showPostOptions(context, post),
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
              child: post.postImage.startsWith('http://') || post.postImage.startsWith('https://')
                  ? Image.network(
                      post.postImage,
                      fit: BoxFit.cover,
                      gaplessPlayback: true,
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
                    )
                  : post.postImage.startsWith('assets/')
                      ? Image.asset(
                          post.postImage,
                          fit: BoxFit.cover,
                          gaplessPlayback: true,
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
                        )
                      : Image.file(
                          File(post.postImage),
                          fit: BoxFit.cover,
                          gaplessPlayback: true,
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
              text: TextSpan(
                style: const TextStyle(
                  fontFamily: 'Manrope',
                  fontSize: 13.5,
                  height: 1.35,
                  color: UColors.softWhite,
                ),
                children: [
                  TextSpan(
                    text: '${post.userHandle} ',
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: UColors.coolGray,
                    ),
                  ),
                  TextSpan(text: post.caption),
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
                GestureDetector(
                  onTap: () {
                    setState(() {
                      isLiked = !isLiked;
                      _likesCount += isLiked ? 1 : -1;
                      if (_likesCount < 0) _likesCount = 0;
                    });
                    final user = UserController.instance.user.value;
                    UPostRepository.instance.toggleLikePost(post.id, user.id, isLiked);
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 8.0),
                    decoration: BoxDecoration(
                      color: isLiked
                          ? UColors.warmCoral.withValues(alpha: 0.18)
                          : UColors.background.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          isLiked ? Iconsax.heart5 : Iconsax.heart,
                          size: 22.0,
                          color: isLiked ? UColors.warmCoral : UColors.softWhite,
                        ),
                        const SizedBox(width: 6.0),
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 200),
                          transitionBuilder: (child, animation) => SlideTransition(
                            position: Tween<Offset>(begin: const Offset(0, 0.5), end: Offset.zero).animate(animation),
                            child: FadeTransition(opacity: animation, child: child),
                          ),
                          child: Text(
                            _formatCount(_likesCount),
                            key: ValueKey(_likesCount),
                            style: TextStyle(
                              fontFamily: 'Manrope',
                              fontSize: 13.0,
                              fontWeight: FontWeight.w600,
                              color: isLiked ? UColors.warmCoral : UColors.softWhite,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Comment Button
                GestureDetector(
                  onTap: () {
                    UCommentModalSheet.show(context, post, onCommentPosted: () {
                      if (mounted) setState(() => _commentsCount++);
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 8.0),
                    decoration: BoxDecoration(
                      color: UColors.background.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Iconsax.message,
                          size: 22.0,
                          color: UColors.softWhite,
                        ),
                        const SizedBox(width: 6.0),
                        Text(
                          _formatCount(_commentsCount),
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
                ),

                // Save / Bookmark Button (Bright Sun #FCDB32 when active)
                GestureDetector(
                  onTap: () {
                    setState(() {
                      isSaved = !isSaved;
                    });
                    final user = UserController.instance.user.value;
                    UUserRepository.instance.toggleSavePost(user.id, post.id, isSaved);
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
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
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

typedef PostCard = UPostCard;
