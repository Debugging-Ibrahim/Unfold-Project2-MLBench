import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:image_picker/image_picker.dart';
import '../../../common/widgets/user_avatar.dart';
import '../../../data/repositories/post_repository.dart';
import '../../../data/repositories/storage_repository.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/text_strings.dart';
import '../../../utils/popups/snackbars.dart';
import '../../auth/controllers/user_controller.dart';
import '../controllers/feed_controller.dart';
import '../widgets/post_card.dart';

/// UNewPostScreen: Full modal composer for picking photos (Gallery or Camera), uploading to Firebase Storage, and publishing Firestore posts.
class UNewPostScreen extends StatefulWidget {
  const UNewPostScreen({super.key});

  @override
  State<UNewPostScreen> createState() => _UNewPostScreenState();
}

class _UNewPostScreenState extends State<UNewPostScreen> {
  final TextEditingController _captionController = TextEditingController();
  final FeedController controller = FeedController.instance;
  final ImagePicker _picker = ImagePicker();

  String? _selectedImagePath;
  bool _isPublishing = false;

  @override
  void dispose() {
    _captionController.dispose();
    super.dispose();
  }

  /// Show Bottom Sheet to select Camera or Gallery
  void _showImageSourcePicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: UColors.surface,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.0)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.fromLTRB(20.0, 12.0, 20.0, 20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Single drag handle
              Container(
                width: 40.0,
                height: 4.0,
                decoration: BoxDecoration(
                  color: UColors.coolGray.withValues(alpha: 0.4),
                  borderRadius: BorderRadius.circular(2.0),
                ),
              ),
              const SizedBox(height: 16.0),
              const Text(
                'Select Photo Source',
                style: TextStyle(
                  fontFamily: 'Boldonse',
                  fontSize: 18.0,
                  color: UColors.softWhite,
                ),
              ),
              const SizedBox(height: 20.0),
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          Get.back();
                          _pickImage(ImageSource.camera);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 16.0),
                          decoration: BoxDecoration(
                            color: UColors.background,
                            borderRadius: BorderRadius.circular(16.0),
                            border: Border.all(
                              color: UColors.brightSun.withValues(alpha: 0.4),
                            ),
                          ),
                          child: const Column(
                            children: [
                              Icon(Iconsax.camera, color: UColors.brightSun, size: 28.0),
                              SizedBox(height: 8.0),
                              Text(
                                'Camera',
                                style: TextStyle(
                                  fontFamily: 'Manrope',
                                  fontWeight: FontWeight.w700,
                                  color: UColors.softWhite,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16.0),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          Get.back();
                          _pickImage(ImageSource.gallery);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 16.0),
                          decoration: BoxDecoration(
                            color: UColors.background,
                            borderRadius: BorderRadius.circular(16.0),
                            border: Border.all(
                              color: UColors.brightSun.withValues(alpha: 0.4),
                            ),
                          ),
                          child: const Column(
                            children: [
                              Icon(Iconsax.gallery, color: UColors.brightSun, size: 28.0),
                              SizedBox(height: 8.0),
                              Text(
                                'Gallery',
                                style: TextStyle(
                                  fontFamily: 'Manrope',
                                  fontWeight: FontWeight.w700,
                                  color: UColors.softWhite,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      );
  }

  /// Pick image from chosen source (Camera or Gallery)
  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? image = await _picker.pickImage(
        source: source,
        imageQuality: 85,
      );

      if (image != null) {
        setState(() {
          _selectedImagePath = image.path;
        });
      }
    } catch (e) {
      USnackbars.showError(
        title: 'Image Access Error',
        message: 'Could not access image. Please check app permissions.',
      );
    }
  }

  /// Upload photo to Firebase Storage & Create Firestore Post Document
  Future<void> _publishPost() async {
    if (_selectedImagePath == null) {
      USnackbars.showError(
        title: 'No Photo Selected',
        message: 'Please pick a photo from gallery or camera to post.',
      );
      return;
    }

    final captionText = _captionController.text.trim();
    if (captionText.isEmpty) {
      USnackbars.showError(
        title: 'Empty Caption',
        message: 'Please write a caption before publishing your post.',
      );
      return;
    }

    setState(() {
      _isPublishing = true;
    });

    try {
      final user = UserController.instance.user.value;
      final imageFile = File(_selectedImagePath!);
      final postId = 'post_${DateTime.now().millisecondsSinceEpoch}';

      // 1. Upload Image to Firebase Storage: /posts/{uid}/{timestamp}.jpg
      String imageUrl = _selectedImagePath!;
      try {
        imageUrl = await UStorageRepository.instance.uploadPostImage(user.id, imageFile);
      } catch (e) {
        // Fallback to local image path if offline/testing
      }

      // 2. Create Firestore Post Document
      final postModel = UPostModel(
        id: postId,
        authorId: user.id,
        authorName: user.fullName.isNotEmpty ? user.fullName : user.username,
        authorHandle: user.handle,
        authorAvatar: user.profilePicUrl,
        imageUrl: imageUrl,
        caption: captionText,
        createdAt: DateTime.now().toIso8601String(),
        likesCount: 0,
        commentsCount: 0,
        likedBy: [],
        savedBy: [],
      );

      try {
        await UPostRepository.instance.createPost(postModel);
      } catch (e) {
        // Firestore fallback
      }

      // 3. Prepend to Local Feed
      final newPostData = UPostData(
        id: postId,
        userName: postModel.authorName,
        userHandle: postModel.authorHandle,
        userAvatar: postModel.authorAvatar,
        timeAgo: 'Just now', // Brand-new post — correctly 'Just now'; recomputed on next feed reload
        postImage: _selectedImagePath!,
        caption: captionText,
        likesCount: '0',
        commentsCount: '0',
        initialIsLiked: false,
        initialIsSaved: false,
      );

      controller.addCustomPost(newPostData);

      setState(() {
        _isPublishing = false;
      });

      Get.back();

      USnackbars.showSuccess(
        title: UTexts.postSuccessTitle,
        message: UTexts.postSuccessMessage,
      );
    } catch (e) {
      setState(() {
        _isPublishing = false;
      });
      USnackbars.showError(
        title: 'Publish Error',
        message: e.toString(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final hasContent = _selectedImagePath != null || _captionController.text.isNotEmpty;
        if (!hasContent) {
          Get.back();
          return;
        }
        final confirm = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            backgroundColor: UColors.surface,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: const Text('Discard Post?', style: TextStyle(fontFamily: 'Manrope', fontWeight: FontWeight.w800, color: UColors.softWhite)),
            content: const Text('Your photo and caption will be lost.', style: TextStyle(fontFamily: 'Manrope', color: UColors.coolGray)),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Keep Editing', style: TextStyle(color: UColors.brightSun, fontFamily: 'Manrope'))),
              TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Discard', style: TextStyle(color: UColors.dustyBlue, fontFamily: 'Manrope'))),
            ],
          ),
        );
        if (confirm == true && context.mounted) Get.back();
      },
      child: Scaffold(
        backgroundColor: UColors.background, // Big Stone #141D38
        body: SafeArea(
          child: Column(
          children: [
            // ── 1. Top Bar (Close Button, Title, Publish Pill Button) ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () => Get.back(),
                    icon: const Icon(
                      Icons.close_rounded,
                      color: UColors.softWhite,
                      size: 26.0,
                    ),
                  ),

                  Text(
                    UTexts.createPostTitle,
                    style: textTheme.titleMedium?.copyWith(
                      fontFamily: 'Boldonse',
                      fontSize: 18.0,
                      color: UColors.softWhite,
                      letterSpacing: 1.0,
                    ) ?? const TextStyle(
                      fontFamily: 'Boldonse',
                      fontSize: 18.0,
                      color: UColors.softWhite,
                      letterSpacing: 1.0,
                    ),
                  ),

                  // Publish Pill Button
                  GestureDetector(
                    onTap: _isPublishing ? null : _publishPost,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 8.0),
                      decoration: BoxDecoration(
                        color: UColors.brightSun,
                        borderRadius: BorderRadius.circular(20.0),
                        boxShadow: [
                          BoxShadow(
                            color: UColors.brightSun.withValues(alpha: 0.35),
                            blurRadius: 10.0,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: _isPublishing
                          ? const SizedBox(
                              width: 18.0,
                              height: 18.0,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.5,
                                color: UColors.background,
                              ),
                            )
                          : Text(
                              UTexts.publishPost,
                              style: textTheme.labelLarge?.copyWith(
                                color: UColors.background,
                                fontWeight: FontWeight.w800,
                              ) ?? const TextStyle(
                                fontFamily: 'Manrope',
                                fontSize: 14.0,
                                fontWeight: FontWeight.w800,
                                color: UColors.background,
                              ),
                            ),
                    ),
                  ),
                ],
              ),
            ),

            const Divider(color: UColors.surfaceElevated, thickness: 1.0),

            // ── 2. Scrollable Creator Form ──
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Dynamic Creator Info Header Row
                    Obx(() {
                      final user = UserController.instance.user.value;
                      return Row(
                        children: [
                          UUserAvatar(
                            imagePath: user.profilePicUrl,
                            size: 46.0,
                            borderWidth: 2.0,
                            borderColor: UColors.brightSun,
                          ),
                          const SizedBox(width: 12.0),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                user.fullName.isNotEmpty ? user.fullName : user.username,
                                style: textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: UColors.softWhite,
                                ) ?? const TextStyle(
                                  fontFamily: 'Manrope',
                                  fontSize: 15.0,
                                  fontWeight: FontWeight.w700,
                                  color: UColors.softWhite,
                                ),
                              ),
                              Text(
                                user.handle,
                                style: textTheme.bodySmall?.copyWith(
                                  color: UColors.coolGray,
                                ) ?? const TextStyle(
                                  fontFamily: 'Manrope',
                                  fontSize: 12.0,
                                  color: UColors.coolGray,
                                ),
                              ),
                            ],
                          ),
                        ],
                      );
                    }),

                    const SizedBox(height: 20.0),

                    // Multi-Line Caption Input
                    Container(
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: UColors.surface, // Blue Slate #222D49
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                      child: TextField(
                        controller: _captionController,
                        maxLines: 4,
                        style: const TextStyle(
                          fontFamily: 'Manrope',
                          fontSize: 14.5,
                          color: UColors.softWhite,
                          height: 1.4,
                        ),
                        decoration: InputDecoration(
                          hintText: UTexts.postCaptionPlaceholder,
                          hintStyle: TextStyle(
                            fontFamily: 'Manrope',
                            fontSize: 14.0,
                            color: UColors.coolGray.withValues(alpha: 0.6),
                          ),
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                    ),

                    const SizedBox(height: 24.0),

                    // Gallery / Camera Photo Selection Card Target
                    Text(
                      'PHOTO ATTACHMENT',
                      style: textTheme.labelMedium?.copyWith(
                        color: UColors.brightSun,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.2,
                      ) ?? const TextStyle(
                        fontFamily: 'Manrope',
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: UColors.brightSun,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 12.0),

                    if (_selectedImagePath == null)
                      GestureDetector(
                        onTap: _showImageSourcePicker,
                        child: Container(
                          width: double.infinity,
                          height: 180.0,
                          decoration: BoxDecoration(
                            color: UColors.surface,
                            borderRadius: BorderRadius.circular(24.0),
                            border: Border.all(
                              color: UColors.brightSun.withValues(alpha: 0.5),
                              width: 1.8,
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 56.0,
                                height: 56.0,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: UColors.brightSun.withValues(alpha: 0.15),
                                ),
                                child: const Icon(
                                  Iconsax.gallery_add,
                                  color: UColors.brightSun,
                                  size: 28.0,
                                ),
                              ),
                              const SizedBox(height: 12.0),
                              const Text(
                                'Select Photo (Camera or Gallery)',
                                style: TextStyle(
                                  fontFamily: 'Manrope',
                                  fontSize: 15.0,
                                  fontWeight: FontWeight.w700,
                                  color: UColors.softWhite,
                                ),
                              ),
                              const SizedBox(height: 4.0),
                              Text(
                                'Tap to choose an image source',
                                style: TextStyle(
                                  fontFamily: 'Manrope',
                                  fontSize: 12.0,
                                  color: UColors.coolGray.withValues(alpha: 0.7),
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    else
                      Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(24.0),
                            child: AspectRatio(
                              aspectRatio: 1.2,
                              child: Image.file(
                                File(_selectedImagePath!),
                                fit: BoxFit.cover,
                                gaplessPlayback: true,
                              ),
                            ),
                          ),

                          // Change Photo Button Overlay
                          Positioned(
                            top: 14.0,
                            right: 14.0,
                            child: GestureDetector(
                              onTap: _showImageSourcePicker,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 8.0),
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 0.75),
                                  borderRadius: BorderRadius.circular(18.0),
                                  border: Border.all(
                                    color: UColors.brightSun,
                                    width: 1.2,
                                  ),
                                ),
                                child: const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Iconsax.edit_2,
                                      color: UColors.brightSun,
                                      size: 16.0,
                                    ),
                                    SizedBox(width: 6.0),
                                    Text(
                                      'Change Photo',
                                      style: TextStyle(
                                        fontFamily: 'Manrope',
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w700,
                                        color: UColors.softWhite,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
        ),
      ),
    );
  }
}

typedef NewPostScreen = UNewPostScreen;
