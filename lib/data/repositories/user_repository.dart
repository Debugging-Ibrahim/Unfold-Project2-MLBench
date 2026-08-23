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

  /// Update single fields in user doc
  Future<void> updateSingleField(String uid, Map<String, dynamic> json) async {
    try {
      await _db.collection('users').doc(uid).update(json);
    } catch (e) {
      throw 'Failed to update profile field: ${e.toString()}';
    }
  }
}
