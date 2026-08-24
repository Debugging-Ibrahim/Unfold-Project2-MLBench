import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

/// UCommentModel: Data model representing a comment under a post.
class UCommentModel {
  final String id;
  final String postId;
  final String authorId;
  final String authorName;
  final String authorAvatar;
  final String text;
  final String createdAt;

  UCommentModel({
    required this.id,
    required this.postId,
    required this.authorId,
    required this.authorName,
    required this.authorAvatar,
    required this.text,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'postId': postId,
      'authorId': authorId,
      'authorName': authorName,
      'authorAvatar': authorAvatar,
      'text': text,
      'createdAt': createdAt,
    };
  }

  factory UCommentModel.fromMap(Map<String, dynamic> map, String docId) {
    return UCommentModel(
      id: docId,
      postId: map['postId'] ?? '',
      authorId: map['authorId'] ?? '',
      authorName: map['authorName'] ?? '',
      authorAvatar: map['authorAvatar'] ?? '',
      text: map['text'] ?? '',
      createdAt: map['createdAt'] ?? '',
    );
  }
}

/// UPostModel: Firestore document representation of a post.
class UPostModel {
  final String id;
  final String authorId;
  final String authorName;
  final String authorHandle;
  final String authorAvatar;
  final String imageUrl;
  final String caption;
  final String createdAt;
  final int likesCount;
  final int commentsCount;
  final List<String> likedBy;
  final List<String> savedBy;
  final String category;

  UPostModel({
    required this.id,
    required this.authorId,
    required this.authorName,
    required this.authorHandle,
    required this.authorAvatar,
    required this.imageUrl,
    required this.caption,
    required this.createdAt,
    this.likesCount = 0,
    this.commentsCount = 0,
    this.likedBy = const [],
    this.savedBy = const [],
    this.category = '',
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'authorId': authorId,
      'authorName': authorName,
      'authorHandle': authorHandle,
      'authorAvatar': authorAvatar,
      'imageUrl': imageUrl,
      'caption': caption,
      'createdAt': createdAt,
      'likesCount': likesCount,
      'commentsCount': commentsCount,
      'likedBy': likedBy,
      'savedBy': savedBy,
      'category': category,
    };
  }

  factory UPostModel.fromMap(Map<String, dynamic> map, String docId) {
    return UPostModel(
      id: docId,
      authorId: map['authorId'] ?? '',
      authorName: map['authorName'] ?? '',
      authorHandle: map['authorHandle'] ?? '',
      authorAvatar: map['authorAvatar'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      caption: map['caption'] ?? '',
      createdAt: map['createdAt'] ?? '',
      likesCount: map['likesCount'] ?? 0,
      commentsCount: map['commentsCount'] ?? 0,
      likedBy: List<String>.from(map['likedBy'] ?? []),
      savedBy: List<String>.from(map['savedBy'] ?? []),
      category: map['category'] ?? '',
    );
  }
}

/// UPostRepository: Firestore service managing 'posts' collection, likes, comments, and post count.
class UPostRepository extends GetxController {
  static UPostRepository get instance => Get.find();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// Create new post document in Firestore
  Future<void> createPost(UPostModel post) async {
    try {
      await _db.collection('posts').doc(post.id).set(post.toJson());
      await incrementUserPostCount(post.authorId);
    } catch (e) {
      throw 'Failed to create post document: ${e.toString()}';
    }
  }

  /// Increment post count field in user doc
  Future<void> incrementUserPostCount(String uid) async {
    try {
      await _db.collection('users').doc(uid).update({
        'postCount': FieldValue.increment(1),
      });
    } catch (e) {
      // Non-fatal if user doc doesn't have postCount field yet
    }
  }

  /// Toggle like/unlike post atomically in Firestore
  Future<void> toggleLikePost(String postId, String userId, bool isLiked) async {
    try {
      final postRef = _db.collection('posts').doc(postId);
      if (isLiked) {
        await postRef.update({
          'likedBy': FieldValue.arrayUnion([userId]),
          'likesCount': FieldValue.increment(1),
        });
      } else {
        await postRef.update({
          'likedBy': FieldValue.arrayRemove([userId]),
          'likesCount': FieldValue.increment(-1),
        });
      }
    } catch (e) {
      // Non-fatal if offline
    }
  }

  /// Add comment to posts/{postId}/comments/{commentId} subcollection & increment commentsCount
  Future<void> addComment(String postId, UCommentModel comment) async {
    try {
      final postRef = _db.collection('posts').doc(postId);
      final commentRef = postRef.collection('comments').doc(comment.id);

      final batch = _db.batch();
      batch.set(commentRef, comment.toJson());
      batch.update(postRef, {'commentsCount': FieldValue.increment(1)});

      await batch.commit();
    } catch (e) {
      throw 'Failed to post comment: ${e.toString()}';
    }
  }

  /// Stream comments for a given post in real-time
  Stream<List<UCommentModel>> streamComments(String postId) {
    return _db
        .collection('posts')
        .doc(postId)
        .collection('comments')
        .orderBy('createdAt', descending: false)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => UCommentModel.fromMap(doc.data(), doc.id))
            .toList());
  }

  /// Fetch all posts ordered by creation date descending
  Future<List<UPostModel>> fetchAllPosts() async {
    try {
      final snapshot = await _db
          .collection('posts')
          .orderBy('createdAt', descending: true)
          .get();

      return snapshot.docs
          .map((doc) => UPostModel.fromMap(doc.data(), doc.id))
          .toList();
    } catch (e) {
      return [];
    }
  }

  /// Real-time Stream of all posts
  Stream<List<UPostModel>> streamAllPosts() {
    return _db
        .collection('posts')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => UPostModel.fromMap(doc.data(), doc.id))
            .toList());
  }

  /// Fetch user timeline posts where authorId == uid
  Future<List<UPostModel>> fetchUserPosts(String uid) async {
    try {
      final snapshot = await _db
          .collection('posts')
          .where('authorId', isEqualTo: uid)
          .get();

      return snapshot.docs
          .map((doc) => UPostModel.fromMap(doc.data(), doc.id))
          .toList();
    } catch (e) {
      return [];
    }
  }

  /// Real-time stream of a specific user's posts, ordered server-side by createdAt descending.
  Stream<List<UPostModel>> streamUserPosts(String uid) {
    return _db
        .collection('posts')
        .where('authorId', isEqualTo: uid)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => UPostModel.fromMap(doc.data(), doc.id))
            .toList());
  }

  /// Fetch saved posts matching a list of saved post IDs
  Future<List<UPostModel>> fetchSavedPosts(List<String> postIds) async {
    if (postIds.isEmpty) return [];
    try {
      final List<UPostModel> savedPosts = [];
      // Firestore field 'FieldPath.documentId' in postIds (chunked by 10)
      for (var i = 0; i < postIds.length; i += 10) {
        final chunk = postIds.sublist(i, i + 10 > postIds.length ? postIds.length : i + 10);
        final snapshot = await _db
            .collection('posts')
            .where(FieldPath.documentId, whereIn: chunk)
            .get();

        savedPosts.addAll(
          snapshot.docs.map((doc) => UPostModel.fromMap(doc.data(), doc.id)),
        );
      }
      return savedPosts;
    } catch (e) {
      return [];
    }
  }
}
