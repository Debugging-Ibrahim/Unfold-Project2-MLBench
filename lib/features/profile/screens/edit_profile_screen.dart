import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:image_picker/image_picker.dart';
import '../../../common/widgets/user_avatar.dart';
import '../../../data/repositories/storage_repository.dart';
import '../../../data/repositories/user_repository.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/popups/snackbars.dart';
import '../../auth/controllers/user_controller.dart';

/// UEditProfileScreen: Screen for modifying user details (name, bio, location, interests, avatar).
class UEditProfileScreen extends StatefulWidget {
  const UEditProfileScreen({super.key});

  @override
  State<UEditProfileScreen> createState() => _UEditProfileScreenState();
}

class _UEditProfileScreenState extends State<UEditProfileScreen> {
  final userController = UserController.instance;
  final ImagePicker _picker = ImagePicker();

  late TextEditingController firstNameController;
  late TextEditingController lastNameController;
  late TextEditingController bioController;
  late TextEditingController addressController;

  String? _newAvatarPath;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    final user = userController.user.value;
    firstNameController = TextEditingController(text: user.firstName);
    lastNameController = TextEditingController(text: user.lastName);
    bioController = TextEditingController(text: user.bio);
    addressController = TextEditingController(text: user.address);
  }

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    bioController.dispose();
    addressController.dispose();
    super.dispose();
  }

  Future<void> _pickNewAvatar() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );
      if (image != null) {
        setState(() {
          _newAvatarPath = image.path;
        });
      }
    } catch (e) {
      USnackbars.showError(
        title: 'Image Error',
        message: 'Could not access device gallery.',
      );
    }
  }

  Future<void> _saveProfileChanges() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final currentUser = userController.user.value;
      String avatarUrl = currentUser.profilePicUrl;

      // 1. Upload new profile picture if picked
      if (_newAvatarPath != null) {
        try {
          avatarUrl = await UStorageRepository.instance.uploadProfileImage(
            currentUser.id,
            File(_newAvatarPath!),
          );
        } catch (e) {
          avatarUrl = _newAvatarPath!; // Local fallback
        }
      }

      // 2. Construct updated user model
      final updatedUser = UUserModel(
        id: currentUser.id,
        username: currentUser.username,
        firstName: firstNameController.text.trim(),
        lastName: lastNameController.text.trim(),
        gender: currentUser.gender,
        dob: currentUser.dob,
        address: addressController.text.trim(),
        bio: bioController.text.trim(),
        profilePicUrl: avatarUrl,
        interests: currentUser.interests,
        following: currentUser.following,
        followers: currentUser.followers,
        savedPosts: currentUser.savedPosts,
        postCount: currentUser.postCount,
        followersCount: currentUser.followersCount,
        followingCount: currentUser.followingCount,
        createdAt: currentUser.createdAt,
      );

      // 3. Save to Firestore & update local state
      await UUserRepository.instance.saveUserRecord(updatedUser);
      userController.updateUserProfile(updatedUser);

      setState(() {
        _isLoading = false;
      });

      Get.back();

      USnackbars.showSuccess(
        title: 'Profile Updated ✨',
        message: 'Your profile changes have been saved.',
      );
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      USnackbars.showError(
        title: 'Update Error',
        message: e.toString(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: UColors.background,
      appBar: AppBar(
        backgroundColor: UColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: UColors.softWhite, size: 20),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'Edit Profile',
          style: textTheme.titleLarge?.copyWith(
            fontFamily: 'Boldonse',
            color: UColors.softWhite,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0, top: 10.0, bottom: 10.0),
            child: GestureDetector(
              onTap: _isLoading ? null : _saveProfileChanges,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 6.0),
                decoration: BoxDecoration(
                  color: UColors.brightSun,
                  borderRadius: BorderRadius.circular(18.0),
                ),
                child: _isLoading
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2, color: UColors.background),
                      )
                    : const Text(
                        'Save',
                        style: TextStyle(
                          fontFamily: 'Manrope',
                          fontWeight: FontWeight.w800,
                          color: UColors.background,
                          fontSize: 13.5,
                        ),
                      ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // Avatar Edit Card
            Center(
              child: Stack(
                children: [
                  UUserAvatar(
                    imagePath: _newAvatarPath ?? userController.user.value.profilePicUrl,
                    size: 100.0,
                    borderWidth: 3.0,
                    borderColor: UColors.brightSun,
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: GestureDetector(
                      onTap: _pickNewAvatar,
                      child: Container(
                        padding: const EdgeInsets.all(8.0),
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: UColors.brightSun,
                        ),
                        child: const Icon(
                          Iconsax.camera,
                          color: UColors.background,
                          size: 18.0,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30.0),

            // Form Inputs
            _buildTextField('First Name', firstNameController, Iconsax.user),
            const SizedBox(height: 16.0),
            _buildTextField('Last Name', lastNameController, Iconsax.user_tag),
            const SizedBox(height: 16.0),
            _buildTextField('Bio / About Me', bioController, Iconsax.document_text, maxLines: 3),
            const SizedBox(height: 16.0),
            _buildTextField('Location / Address', addressController, Iconsax.location),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller,
    IconData icon, {
    int maxLines = 1,
  }) {
    return Container(
      padding: const EdgeInsets.all(14.0),
      decoration: BoxDecoration(
        color: UColors.surface,
        borderRadius: BorderRadius.circular(20.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'Manrope',
              fontSize: 12.0,
              fontWeight: FontWeight.w700,
              color: UColors.brightSun,
            ),
          ),
          const SizedBox(height: 6.0),
          TextField(
            controller: controller,
            maxLines: maxLines,
            style: const TextStyle(
              fontFamily: 'Manrope',
              fontSize: 14.5,
              color: UColors.softWhite,
            ),
            decoration: InputDecoration(
              prefixIcon: Icon(icon, color: UColors.coolGray, size: 20),
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 4.0),
            ),
          ),
        ],
      ),
    );
  }
}
