import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

/// UUserModel: Data model representing user profile document in Firestore.
class UUserModel {
  final String id;
  final String username;
  final String firstName;
  final String lastName;
  final String gender;
  final String dob;
  final String address;
  final String bio;
  final String profilePicUrl;
  final List<String> interests;
  final List<String> following;
  final List<String> followers;
  final List<String> savedPosts;
  final int postCount;
  final int followersCount;
  final int followingCount;
  final String createdAt;

  UUserModel({
    required this.id,
    required this.username,
    required this.firstName,
    required this.lastName,
    required this.gender,
    required this.dob,
    this.address = '',
    this.bio = '',
    this.profilePicUrl = '',
    this.interests = const [],
    this.following = const [],
    this.followers = const [],
    this.savedPosts = const [],
    this.postCount = 0,
    this.followersCount = 0,
    this.followingCount = 0,
    required this.createdAt,
  });

  String get fullName => '$firstName $lastName'.trim();
  String get handle => username.startsWith('@') ? username : '@$username';

  /// Returns uppercase initials from first and last name (e.g. "JD" for John Doe)
  String get initials {
    final first = firstName.trim();
    final last = lastName.trim();
    if (first.isEmpty && last.isEmpty) return username.isNotEmpty ? username[0].toUpperCase() : 'U';
    if (last.isEmpty) return first[0].toUpperCase();
    return '${first[0]}${last[0]}'.toUpperCase();
  }


  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username.toLowerCase().replaceAll('@', ''),
      'firstName': firstName,
      'lastName': lastName,
      'fullName': fullName,
      'gender': gender,
      'dob': dob,
      'address': address,
      'bio': bio,
      'profilePicUrl': profilePicUrl,
      'interests': interests,
      'following': following,
      'followers': followers,
      'savedPosts': savedPosts,
      'postCount': postCount,
      'followersCount': followersCount,
      'followingCount': followingCount,
      'createdAt': createdAt,
    };
  }

  factory UUserModel.fromMap(Map<String, dynamic> map, String docId) {
    return UUserModel(
      id: docId,
      username: map['username'] ?? '',
      firstName: map['firstName'] ?? '',
      lastName: map['lastName'] ?? '',
      gender: map['gender'] ?? '',
      dob: map['dob'] ?? '',
      address: map['address'] ?? '',
      bio: map['bio'] ?? '',
      profilePicUrl: map['profilePicUrl'] ?? '',
      interests: List<String>.from(map['interests'] ?? []),
      following: List<String>.from(map['following'] ?? []),
      followers: List<String>.from(map['followers'] ?? []),
      savedPosts: List<String>.from(map['savedPosts'] ?? []),
      postCount: map['postCount'] ?? 0,
      followersCount: map['followersCount'] ?? (map['followers'] != null ? (map['followers'] as List).length : 0),
      followingCount: map['followingCount'] ?? (map['following'] != null ? (map['following'] as List).length : 0),
      createdAt: map['createdAt'] ?? '',
    );
  }
}

/// UUserRepository: Service for interacting with Firestore 'users' collection.
class UUserRepository extends GetxController {
  static UUserRepository get instance => Get.find();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// Save user document to Firestore
  Future<void> saveUserRecord(UUserModel user) async {
    try {
      await _db.collection('users').doc(user.id).set(user.toJson());
    } catch (e) {
      throw 'Failed to save user profile: ${e.toString()}';
    }
  }

  /// Check if a username is already taken in Firestore
  Future<bool> checkUsernameExists(String username) async {
    try {
      final cleanUsername = username.trim().toLowerCase().replaceAll('@', '');
      if (cleanUsername.isEmpty) return false;

      final querySnapshot = await _db
          .collection('users')
          .where('username', isEqualTo: cleanUsername)
          .limit(1)
          .get();

      return querySnapshot.docs.isNotEmpty;
    } catch (e) {
      return false;
    }
  }

  /// Fetch user document by UID
  Future<UUserModel?> fetchUserDetails(String uid) async {
    try {
      final docSnapshot = await _db.collection('users').doc(uid).get();
      if (docSnapshot.exists && docSnapshot.data() != null) {
        return UUserModel.fromMap(docSnapshot.data()!, docSnapshot.id);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// Follow target user (atomic updates to following/followers arrays and counters)
  Future<void> followUser(String currentUid, String targetUid) async {
    try {
      final batch = _db.batch();

      final currentUserRef = _db.collection('users').doc(currentUid);
      final targetUserRef = _db.collection('users').doc(targetUid);

      batch.update(currentUserRef, {
        'following': FieldValue.arrayUnion([targetUid]),
        'followingCount': FieldValue.increment(1),
      });

      batch.update(targetUserRef, {
        'followers': FieldValue.arrayUnion([currentUid]),
        'followersCount': FieldValue.increment(1),
      });

      await batch.commit();
    } catch (e) {
      throw 'Failed to follow user: ${e.toString()}';
    }
  }

  /// Unfollow target user (atomic updates to following/followers arrays and counters)
  Future<void> unfollowUser(String currentUid, String targetUid) async {
    try {
      final batch = _db.batch();

      final currentUserRef = _db.collection('users').doc(currentUid);
      final targetUserRef = _db.collection('users').doc(targetUid);

      batch.update(currentUserRef, {
        'following': FieldValue.arrayRemove([targetUid]),
        'followingCount': FieldValue.increment(-1),
      });

      batch.update(targetUserRef, {
        'followers': FieldValue.arrayRemove([currentUid]),
        'followersCount': FieldValue.increment(-1),
      });

      await batch.commit();
    } catch (e) {
      throw 'Failed to unfollow user: ${e.toString()}';
    }
  }

  /// Toggle save post in user's savedPosts array
  Future<void> toggleSavePost(String uid, String postId, bool isSaved) async {
    try {
      final userRef = _db.collection('users').doc(uid);
      if (isSaved) {
        await userRef.update({
          'savedPosts': FieldValue.arrayUnion([postId]),
        });
      } else {
        await userRef.update({
          'savedPosts': FieldValue.arrayRemove([postId]),
        });
      }
    } catch (e) {
      // Non-fatal if offline
    }
  }

  /// Update single fields in user doc
  Future<void> updateSingleField(String uid, Map<String, dynamic> json) async {
    try {
      await _db.collection('users').doc(uid).update(json);
    } catch (e) {
      throw 'Failed to update profile field: ${e.toString()}';
    }
  }

  /// Fetch the current list of saved post IDs directly from Firestore.
  /// Use this instead of UserController.user.value.savedPosts to avoid
  /// stale in-memory state after a save action within the same session.
  Future<List<String>> fetchSavedPostIds(String uid) async {
    try {
      final doc = await _db.collection('users').doc(uid).get();
      if (!doc.exists || doc.data() == null) return [];
      return List<String>.from(doc.data()!['savedPosts'] ?? []);
    } catch (e) {
      return [];
    }
  }

  /// Search users matching username query in Firestore
  Future<List<UUserModel>> searchUsersByUsername(String query) async {
    try {
      final cleanQuery = query.trim().toLowerCase().replaceAll('@', '');
      if (cleanQuery.isEmpty) return [];

      final snapshot = await _db
          .collection('users')
          .where('username', isGreaterThanOrEqualTo: cleanQuery)
          .where('username', isLessThanOrEqualTo: '$cleanQuery\uf8ff')
          .limit(20)
          .get();

      return snapshot.docs
          .map((doc) => UUserModel.fromMap(doc.data(), doc.id))
          .toList();
    } catch (e) {
      return [];
    }
  }

  /// Fetch recommended users matching interests or fallback to top users
  Future<List<UUserModel>> fetchRecommendedUsers(List<String> userInterests) async {
    try {
      if (userInterests.isNotEmpty) {
        final snapshot = await _db
            .collection('users')
            .where('interests', arrayContainsAny: userInterests)
            .limit(20)
            .get();

        if (snapshot.docs.isNotEmpty) {
          return snapshot.docs
              .map((doc) => UUserModel.fromMap(doc.data(), doc.id))
              .toList();
        }
      }

      // Fallback: fetch all users
      final snapshot = await _db.collection('users').limit(20).get();
      return snapshot.docs
          .map((doc) => UUserModel.fromMap(doc.data(), doc.id))
          .toList();
    } catch (e) {
      return [];
    }
  }
}
