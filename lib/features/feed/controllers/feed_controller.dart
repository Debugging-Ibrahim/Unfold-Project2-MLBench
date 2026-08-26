import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../data/repositories/post_repository.dart';
import '../../../features/auth/controllers/user_controller.dart';
import '../../../utils/local_storage/storage_utillity.dart';
import '../screens/feed_screen.dart';
import '../widgets/post_card.dart';

/// FeedController: GetX controller managing the Feed screen's post stream & pagination.
class FeedController extends GetxController {
  static FeedController get instance => Get.find();

  // Reactive Feed State
  final RxBool isLoading = false.obs;
  final RxBool isLoadingMore = false.obs;
  final RxBool hasMorePosts = true.obs;
  final RxBool hasFollows = true.obs;

  // Reactive List of Posts
  final RxList<UPostData> postsList = <UPostData>[].obs;

  // Story like state — GetX-owned RxBool replacing previous _isLiked State field
  final RxBool isStoryLiked = false.obs;

  StreamSubscription<List<UPostModel>>? _feedSubscription;
  DocumentSnapshot? _lastDocument;

  void toggleStoryLike() => isStoryLiked.value = !isStoryLiked.value;
  void resetStoryLike() => isStoryLiked.value = false;

  @override
  void onInit() {
    super.onInit();
    loadPosts();
  }

  @override
  void onClose() {
    _feedSubscription?.cancel();
    super.onClose();
  }

  /// Primary entry point: subscribes to Firestore posts from followed users only.
  Future<void> loadPosts() async {
    isLoading.value = true;
    _lastDocument = null;
    hasMorePosts.value = true;

    // Cancel any existing subscription before starting a new one
    await _feedSubscription?.cancel();
    _feedSubscription = null;

    final currentUser = UserController.instance.user.value;
    final followingIds = List<String>.from(currentUser.following);

    if (followingIds.isEmpty) {
      hasFollows.value = false;
      // Show only seeded demo posts when not following anyone
      postsList.assignAll(FeedScreen.seededPosts);
      isLoading.value = false;
      return;
    }

    hasFollows.value = true;

    // Subscribe to live stream of followed users' posts
    _feedSubscription = UPostRepository.instance
        .streamFollowingPosts(followingIds)
        .listen(
      (livePosts) {
        final currentUid = UserController.instance.user.value.id;
        final savedPostIds = UserController.instance.user.value.savedPosts;

        final firestorePosts = livePosts.map((p) {
          return UPostData(
            id: p.id,
            authorId: p.authorId,
            userName: p.authorName,
            userHandle: p.authorHandle,
            userAvatar: p.authorAvatar,
            timeAgo: _relativeTime(p.createdAt),
            postImage: p.imageUrl,
            caption: p.caption,
            likesCount: p.likesCount.toString(),
            commentsCount: p.commentsCount.toString(),
            initialIsLiked: p.likedBy.contains(currentUid),
            initialIsSaved: savedPostIds.contains(p.id),
          );
        }).toList();

        // Merge with local custom posts (user's own posts posted from this device)
        final customPosts = _loadCustomPostsFromStorage();
        final Map<String, UPostData> combined = {};
        for (var p in firestorePosts) {
          combined[p.id] = p;
        }
        for (var p in customPosts) {
          combined[p.id] = p;
        }

        postsList.assignAll(combined.values.toList());
        isLoading.value = false;
      },
      onError: (e) {
        // Non-fatal: fall back to seeded posts on stream error
        postsList.assignAll(FeedScreen.seededPosts);
        isLoading.value = false;
      },
    );
  }

  /// Paginated fetch triggered by infinite scroll
  Future<void> fetchNextPage() async {
    if (isLoadingMore.value || !hasMorePosts.value) return;

    final currentUser = UserController.instance.user.value;
    final followingIds = List<String>.from(currentUser.following);
    if (followingIds.isEmpty) return;

    isLoadingMore.value = true;
    try {
      final res = await UPostRepository.instance.fetchFollowingPostsPaginated(
        followingIds: followingIds,
        lastDocument: _lastDocument,
        limit: 10,
      );

      if (res.posts.isNotEmpty) {
        _lastDocument = res.lastDoc;
        hasMorePosts.value = res.hasMore;

        final currentUid = currentUser.id;
        final savedPostIds = currentUser.savedPosts;

        final newPosts = res.posts.map((p) {
          return UPostData(
            id: p.id,
            authorId: p.authorId,
            userName: p.authorName,
            userHandle: p.authorHandle,
            userAvatar: p.authorAvatar,
            timeAgo: _relativeTime(p.createdAt),
            postImage: p.imageUrl,
            caption: p.caption,
            likesCount: p.likesCount.toString(),
            commentsCount: p.commentsCount.toString(),
            initialIsLiked: p.likedBy.contains(currentUid),
            initialIsSaved: savedPostIds.contains(p.id),
          );
        }).toList();

        final existingIds = postsList.map((p) => p.id).toSet();
        for (var p in newPosts) {
          if (!existingIds.contains(p.id)) {
            postsList.add(p);
          }
        }
      } else {
        hasMorePosts.value = false;
      }
    } catch (_) {
      // Non-fatal
    } finally {
      isLoadingMore.value = false;
    }
  }

  /// Prepend a newly published custom post and persist to ULocalStorage.
  void addCustomPost(UPostData newPost) {
    postsList.insert(0, newPost);
    _saveCustomPostsToStorage();
  }

  /// Pull-to-refresh handler — re-subscribes the stream and triggers haptics.
  Future<void> refreshFeed() async {
    HapticFeedback.mediumImpact();
    await loadPosts();
  }

  // ── Local Storage helpers ──

  List<UPostData> _loadCustomPostsFromStorage() {
    final List<dynamic>? rawCustomPosts =
        ULocalStorage.instance().readData<List<dynamic>>('user_custom_posts');
    if (rawCustomPosts == null) return [];
    return rawCustomPosts.map((jsonMap) {
      final Map<String, dynamic> map = Map<String, dynamic>.from(jsonMap as Map);
      return UPostData(
        id: map['id'] ?? '',
        authorId: map['authorId'] ?? '',
        userName: map['userName'] ?? '',
        userHandle: map['userHandle'] ?? '',
        userAvatar: map['userAvatar'] ?? '',
        timeAgo: map['timeAgo'] ?? '',
        postImage: map['postImage'] ?? '',
        caption: map['caption'] ?? '',
        likesCount: map['likesCount'] ?? '0',
        commentsCount: map['commentsCount'] ?? '0',
        initialIsLiked: map['initialIsLiked'] ?? false,
        initialIsSaved: map['initialIsSaved'] ?? false,
      );
    }).toList();
  }

  void _saveCustomPostsToStorage() {
    final userPosts = postsList
        .where((p) => p.id.startsWith('post_'))
        .map((p) => {
              'id': p.id,
              'authorId': p.authorId,
              'userName': p.userName,
              'userHandle': p.userHandle,
              'userAvatar': p.userAvatar,
              'timeAgo': p.timeAgo,
              'postImage': p.postImage,
              'caption': p.caption,
              'likesCount': p.likesCount,
              'commentsCount': p.commentsCount,
              'initialIsLiked': p.initialIsLiked,
              'initialIsSaved': p.initialIsSaved,
            })
        .toList();

    ULocalStorage.instance().writeData('user_custom_posts', userPosts);
  }

  /// Converts a Firestore ISO8601 [createdAt] string to a human-readable relative time.
  static String _relativeTime(String createdAt) {
    if (createdAt.isEmpty) return '—';
    final posted = DateTime.tryParse(createdAt);
    if (posted == null) return '—';
    final diff = DateTime.now().difference(posted);
    if (diff.inSeconds < 60) return 'Just now';
    if (diff.inMinutes < 60) {
      final m = diff.inMinutes;
      return '$m ${m == 1 ? "min" : "mins"} ago';
    }
    if (diff.inHours < 24) {
      final h = diff.inHours;
      return '$h ${h == 1 ? "hr" : "hrs"} ago';
    }
    if (diff.inDays < 7) {
      final d = diff.inDays;
      return '$d ${d == 1 ? "day" : "days"} ago';
    }
    const months = ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];
    return '${months[posted.month - 1]} ${posted.day}';
  }
}
