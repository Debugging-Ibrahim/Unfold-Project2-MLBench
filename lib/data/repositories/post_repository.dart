import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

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
    );
  }
}

/// UPostRepository: Firestore service managing 'posts' collection and user post counts.
class UPostRepository extends GetxController {
  static UPostRepository get instance => Get.find();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// Create new post document in Firestore
  Future<void> createPost(UPostModel post) async {
    try {
      await _db.collection('posts').doc(post.id).set(post.toJson());

      // Increment post count in users/{uid} doc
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
}
