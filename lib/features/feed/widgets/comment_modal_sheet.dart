import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../common/widgets/user_avatar.dart';
import '../../../data/repositories/post_repository.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/popups/snackbars.dart';
import '../../auth/controllers/user_controller.dart';
import 'post_card.dart';

/// UCommentModalSheet: Glassmorphic slide-up modal for displaying and submitting post comments.
class UCommentModalSheet extends StatefulWidget {
  const UCommentModalSheet({
    super.key,
    required this.post,
    this.onCommentPosted,
  });

  final UPostData post;
  final VoidCallback? onCommentPosted;

  static void show(BuildContext context, UPostData post, {VoidCallback? onCommentPosted}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => UCommentModalSheet(post: post, onCommentPosted: onCommentPosted),
    );
  }

  @override
  State<UCommentModalSheet> createState() => _UCommentModalSheetState();
}

class _UCommentModalSheetState extends State<UCommentModalSheet> {
  final TextEditingController _commentController = TextEditingController();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  Future<void> _submitComment() async {
    final text = _commentController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _isSubmitting = true;
    });

    try {
      final user = UserController.instance.user.value;
      final comment = UCommentModel(
        id: 'comment_${DateTime.now().millisecondsSinceEpoch}',
        postId: widget.post.id,
        authorId: user.id,
        authorName: user.fullName.isNotEmpty ? user.fullName : user.username,
        authorAvatar: user.profilePicUrl,
        text: text,
        createdAt: DateTime.now().toIso8601String(),
      );

      await UPostRepository.instance.addComment(widget.post.id, comment);

      _commentController.clear();
      widget.onCommentPosted?.call(); // notify PostCard to increment counter
      setState(() {
        _isSubmitting = false;
      });
    } catch (e) {
      setState(() {
        _isSubmitting = false;
      });
      USnackbars.showError(
        title: 'Comment Error',
        message: 'Could not post comment. Please try again.',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      height: MediaQuery.of(context).size.height * 0.65 + bottomInset,
      padding: EdgeInsets.only(bottom: bottomInset),
      decoration: const BoxDecoration(
        color: UColors.background, // Big Stone #141D38
        borderRadius: BorderRadius.vertical(top: Radius.circular(28.0)),
        border: Border(
          top: BorderSide(
            color: UColors.surfaceElevated,
            width: 1.2,
          ),
        ),
      ),
      child: Column(
        children: [
          // Drag Handle & Title Bar
          Container(
            margin: const EdgeInsets.only(top: 12.0, bottom: 8.0),
            width: 44.0,
            height: 4.5,
            decoration: BoxDecoration(
              color: UColors.coolGray.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(2.5),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Comments',
                  style: textTheme.titleLarge?.copyWith(
                    fontFamily: 'Boldonse',
                    fontSize: 20.0,
                    color: UColors.softWhite,
                  ),
                ),
                IconButton(
                  onPressed: () => Get.back(),
                  icon: const Icon(Icons.close_rounded, color: UColors.coolGray),
                ),
              ],
            ),
          ),

          const Divider(color: UColors.surfaceElevated, height: 1.0),

          // Live Firestore Comments Stream
          Expanded(
            child: StreamBuilder<List<UCommentModel>>(
              stream: UPostRepository.instance.streamComments(widget.post.id),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(color: UColors.brightSun),
                  );
                }

                final comments = snapshot.data ?? [];

                if (comments.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Iconsax.message_text,
                          color: UColors.coolGray,
                          size: 40.0,
                        ),
                        const SizedBox(height: 12.0),
                        Text(
                          'No comments yet',
                          style: textTheme.titleMedium?.copyWith(
                            fontFamily: 'Manrope',
                            color: UColors.softWhite,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4.0),
                        Text(
                          'Be the first to share your thoughts!',
                          style: textTheme.bodySmall?.copyWith(
                            fontFamily: 'Manrope',
                            color: UColors.coolGray,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.all(20.0),
                  itemCount: comments.length,
                  separatorBuilder: (context, index) => const SizedBox(height: 16.0),
                  itemBuilder: (context, index) {
                    final comment = comments[index];
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        UUserAvatar(
                          imagePath: comment.authorAvatar,
                          size: 38.0,
                          showBorder: false,
                        ),
                        const SizedBox(width: 12.0),
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(12.0),
                            decoration: BoxDecoration(
                              color: UColors.surface,
                              borderRadius: BorderRadius.circular(16.0),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  comment.authorName,
                                  style: textTheme.bodyMedium?.copyWith(
                                    fontFamily: 'Manrope',
                                    fontWeight: FontWeight.w700,
                                    color: UColors.brightSun,
                                    fontSize: 13.0,
                                  ),
                                ),
                                const SizedBox(height: 4.0),
                                Text(
                                  comment.text,
                                  style: textTheme.bodyMedium?.copyWith(
                                    fontFamily: 'Manrope',
                                    color: UColors.softWhite,
                                    fontSize: 13.5,
                                    height: 1.3,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          ),

          // Input Bar at bottom
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
            decoration: const BoxDecoration(
              color: UColors.surface,
              border: Border(
                top: BorderSide(
                  color: UColors.surfaceElevated,
                  width: 1.0,
                ),
              ),
            ),
            child: Row(
              children: [
                Obx(() => UUserAvatar(
                      imagePath: UserController.instance.user.value.profilePicUrl,
                      size: 36.0,
                      showBorder: false,
                    )),
                const SizedBox(width: 10.0),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14.0),
                    decoration: BoxDecoration(
                      color: UColors.background,
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                    child: TextField(
                      controller: _commentController,
                      style: const TextStyle(
                        fontFamily: 'Manrope',
                        fontSize: 14.0,
                        color: UColors.softWhite,
                      ),
                      decoration: const InputDecoration(
                        hintText: 'Add a comment...',
                        hintStyle: TextStyle(
                          fontFamily: 'Manrope',
                          fontSize: 13.5,
                          color: UColors.coolGray,
                        ),
                        border: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(vertical: 10.0),
                      ),
                      onSubmitted: (_) => _submitComment(),
                    ),
                  ),
                ),
                const SizedBox(width: 8.0),
                GestureDetector(
                  onTap: _isSubmitting ? null : _submitComment,
                  child: Container(
                    width: 38.0,
                    height: 38.0,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: UColors.brightSun,
                    ),
                    child: _isSubmitting
                        ? const Center(
                            child: SizedBox(
                              width: 16.0,
                              height: 16.0,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.0,
                                color: UColors.background,
                              ),
                            ),
                          )
                        : const Icon(
                            Iconsax.send_1,
                            color: UColors.background,
                            size: 18.0,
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
