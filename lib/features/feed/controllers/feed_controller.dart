import 'package:get/get.dart';
import '../../../data/repositories/post_repository.dart';
import '../../../utils/local_storage/storage_utillity.dart';
import '../screens/feed_screen.dart';
import '../widgets/post_card.dart';

/// FeedController: GetX controller managing UI state, Firestore sync & local post storage for the Feed screen.
class FeedController extends GetxController {
  static FeedController get instance => Get.find();

  // Reactive Feed State
  final RxBool isLoading = false.obs;
  final RxBool hasFollows = true.obs;

  // Reactive List of Posts
  final RxList<UPostData> postsList = <UPostData>[].obs;

  // Story like state — GetX-owned RxBool replacing the previous _isLiked State field
  // in story_view_modal.dart. Scoped to the currently-open story session;
  // reset to false in onInit (and should also be reset when a new story opens).
  final RxBool isStoryLiked = false.obs;

  /// Toggle the like state for the currently-viewed story.
  void toggleStoryLike() => isStoryLiked.value = !isStoryLiked.value;

  /// Reset story like state — call when a new story session begins.
  void resetStoryLike() => isStoryLiked.value = false;

  @override
  void onInit() {
    super.onInit();
    loadPosts();
  }

  /// Load posts: fetches Firestore posts, merges with local custom posts and seeded posts
  Future<void> loadPosts() async {
    List<UPostData> firestorePosts = [];

    try {
      final livePosts = await UPostRepository.instance.fetchAllPosts();
      firestorePosts = livePosts.map((p) {
        return UPostData(
          id: p.id,
          userName: p.authorName,
          userHandle: p.authorHandle,
          userAvatar: p.authorAvatar,
          timeAgo: 'Just now',
          postImage: p.imageUrl,
          caption: p.caption,
          likesCount: p.likesCount.toString(),
          commentsCount: p.commentsCount.toString(),
          initialIsLiked: false,
          initialIsSaved: false,
        );
      }).toList();
    } catch (e) {
      // Fallback if offline
    }

    final List<dynamic>? rawCustomPosts =
        ULocalStorage.instance().readData<List<dynamic>>('user_custom_posts');

    List<UPostData> customPosts = [];
    if (rawCustomPosts != null) {
      customPosts = rawCustomPosts.map((jsonMap) {
        final Map<String, dynamic> map =
            Map<String, dynamic>.from(jsonMap as Map);
        return UPostData(
          id: map['id'] ?? '',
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

    // Merge uniquely by post id
    final Map<String, UPostData> combined = {};
    for (var p in firestorePosts) {
      combined[p.id] = p;
    }
    for (var p in customPosts) {
      combined[p.id] = p;
    }
    for (var p in FeedScreen.seededPosts) {
      combined[p.id] = p;
    }

    postsList.assignAll(combined.values.toList());
  }

  /// Prepend a newly published custom post and persist to ULocalStorage
  void addCustomPost(UPostData newPost) {
    postsList.insert(0, newPost);
    _saveCustomPostsToStorage();
  }

  void _saveCustomPostsToStorage() {
    final userPosts = postsList
        .where((p) => p.id.startsWith('post_'))
        .map((p) => {
              'id': p.id,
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

  /// Refresh Feed stream handler
  Future<void> refreshFeed() async {
    isLoading.value = true;
    await loadPosts();
    isLoading.value = false;
  }
}
