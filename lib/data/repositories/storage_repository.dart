import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:get/get.dart';

/// UStorageRepository: Service for uploading media assets to Firebase Storage.
class UStorageRepository extends GetxController {
  static UStorageRepository get instance => Get.find();

  final FirebaseStorage _storage = FirebaseStorage.instance;

  /// Upload a post image file to Firebase Storage under /posts/{uid}/{timestamp}.jpg
  /// Returns public download URL String.
  Future<String> uploadPostImage(String uid, File imageFile) async {
    try {
      final fileName = '${DateTime.now().millisecondsSinceEpoch}.jpg';
      final ref = _storage.ref().child('posts').child(uid).child(fileName);

      final uploadTask = await ref.putFile(
        imageFile,
        SettableMetadata(contentType: 'image/jpeg'),
      );

      final downloadUrl = await uploadTask.ref.getDownloadURL();
      return downloadUrl;
    } catch (e) {
      throw 'Failed to upload image: ${e.toString()}';
    }
  }

  /// Upload a profile avatar image to Firebase Storage under /profiles/{uid}/{timestamp}.jpg
  Future<String> uploadProfileImage(String uid, File imageFile) async {
    try {
      final fileName = '${DateTime.now().millisecondsSinceEpoch}.jpg';
      final ref = _storage.ref().child('profiles').child(uid).child(fileName);

      final uploadTask = await ref.putFile(
        imageFile,
        SettableMetadata(contentType: 'image/jpeg'),
      );

      return await uploadTask.ref.getDownloadURL();
    } catch (e) {
      throw 'Failed to upload profile picture: ${e.toString()}';
    }
  }
}
