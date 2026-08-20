import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:image_picker/image_picker.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/image_strings.dart';
import '../../../utils/constants/text_strings.dart';
import '../../../utils/popups/snackbars.dart';
import '../controllers/feed_controller.dart';
import '../widgets/post_card.dart';

/// UNewPostScreen: Full modal composer for picking gallery photos and publishing new posts.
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

  @override
  void dispose() {
    _captionController.dispose();
    super.dispose();
  }

  Future<void> _pickImageFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );

      if (image != null) {
        setState(() {
          _selectedImagePath = image.path;
        });
      }
    } catch (e) {
      USnackbars.showError(
        title: 'Gallery Access Error',
        message: 'Could not access device gallery. Please try again.',
      );
    }
  }

  void _publishPost() {
    if (_selectedImagePath == null) {
      USnackbars.showError(
        title: 'No Photo Selected',
        message: 'Please pick a photo from your gallery to post.',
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

    final newPost = UPostData(
      id: 'post_${DateTime.now().millisecondsSinceEpoch}',
      userName: 'Mira Davis',
      userHandle: '@mira_davis',
      userAvatar: UImages.onBoardingOrbitHub,
      timeAgo: 'Just now',
      postImage: _selectedImagePath!,
      caption: captionText,
      likesCount: '1',
      commentsCount: '0',
      initialIsLiked: true,
      initialIsSaved: false,
    );

    // Save & Prepend to Feed
    controller.addCustomPost(newPost);

    Get.back();

    USnackbars.showSuccess(
      title: UTexts.postSuccessTitle,
      message: UTexts.postSuccessMessage,
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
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
                    onTap: _publishPost,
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
                      child: Text(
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
                    // Creator Info Header Row
                    Row(
                      children: [
                        Container(
                          width: 46.0,
                          height: 46.0,
                          padding: const EdgeInsets.all(2.0),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: UColors.brightSun,
                              width: 2.0,
                            ),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(23.0),
                            child: Image.asset(
                              UImages.onBoardingOrbitHub,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12.0),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              UTexts.profileName,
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
                              UTexts.profileHandle,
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
                    ),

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

                    // Gallery Photo Selection Card Target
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
                        onTap: _pickImageFromGallery,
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
                                'Choose Photo from Gallery',
                                style: TextStyle(
                                  fontFamily: 'Manrope',
                                  fontSize: 15.0,
                                  fontWeight: FontWeight.w700,
                                  color: UColors.softWhite,
                                ),
                              ),
                              const SizedBox(height: 4.0),
                              Text(
                                'Tap to select an image from your device storage',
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
                              onTap: _pickImageFromGallery,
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
    );
  }
}

typedef NewPostScreen = UNewPostScreen;
