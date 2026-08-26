import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../data/repositories/post_repository.dart';
import '../../../data/repositories/user_repository.dart';
import '../../../features/auth/controllers/user_controller.dart';
import '../../../features/profile/controllers/profile_controller.dart';
import '../../../utils/popups/snackbars.dart';

/// PostCardController: GetX controller managing the per-post reactive state
/// for like, save, and comment-count interactions.
///
/// Tagged with post.id so each card in a list gets its own isolated instance.
/// No StatefulWidget or setState — all UI state is Rx and consumed via Obx.
class PostCardController extends GetxController {
  PostCardController({
    required this.postId,
    required bool initialIsLiked,
    required bool initialIsSaved,
    required int initialLikesCount,
    required int initialCommentsCount,
  })  : isLiked = initialIsLiked.obs,
        isSaved = initialIsSaved.obs,
        likesCount = initialLikesCount.obs,
        commentsCount = initialCommentsCount.obs;

  final String postId;

  final RxBool isLiked;
  final RxBool isSaved;
  final RxInt likesCount;
  final RxInt commentsCount;

  /// Toggles the like state and fires the Firestore write with optimistic revert on error.
  Future<void> toggleLike() async {
    HapticFeedback.lightImpact();
    isLiked.value = !isLiked.value;
    likesCount.value += isLiked.value ? 1 : -1;
    if (likesCount.value < 0) likesCount.value = 0;

    final user = UserController.instance.user.value;
    try {
      await UPostRepository.instance.toggleLikePost(postId, user.id, isLiked.value);
    } catch (_) {
      // Revert on failure
      isLiked.value = !isLiked.value;
      likesCount.value += isLiked.value ? 1 : -1;
      USnackbars.showError(title: 'Error', message: 'Could not update like. Try again.');
    }
  }

  /// Toggles the save state and fires the Firestore write, then refreshes
  /// ProfileController's saved-posts cache so the Saved tab is up-to-date.
  Future<void> toggleSave() async {
    HapticFeedback.lightImpact();
    isSaved.value = !isSaved.value;

    final user = UserController.instance.user.value;
    try {
      await UUserRepository.instance.toggleSavePost(user.id, postId, isSaved.value);
      // Refresh Saved tab cache if ProfileController is registered
      if (Get.isRegistered<ProfileController>()) {
        ProfileController.instance.refreshSavedPosts();
      }
    } catch (_) {
      isSaved.value = !isSaved.value; // Revert on failure
      USnackbars.showError(title: 'Error', message: 'Could not update save. Try again.');
    }
  }

  /// Called from the comment modal callback when a comment is successfully posted.
  void incrementComments() => commentsCount.value++;

  /// Parses abbreviated like/comment counts such as '72.4k' or '1.2M'.
  static int parseCount(String raw) {
    final s = raw.trim().toLowerCase();
    if (s.isEmpty) return 0;
    if (s.endsWith('k')) {
      return ((double.tryParse(s.replaceAll('k', '')) ?? 0) * 1000).round();
    } else if (s.endsWith('m')) {
      return ((double.tryParse(s.replaceAll('m', '')) ?? 0) * 1000000).round();
    }
    return int.tryParse(s) ?? 0;
  }

  /// Formats an int count back to an abbreviated string for display.
  static String formatCount(int count) {
    if (count >= 1000000) return '${(count / 1000000).toStringAsFixed(1)}M';
    if (count >= 1000) return '${(count / 1000).toStringAsFixed(1)}k';
    return count.toString();
  }
}
