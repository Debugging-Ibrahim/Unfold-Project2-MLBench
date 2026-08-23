import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../utils/constants/colors.dart';
import '../controllers/feed_controller.dart';
import 'story_avatar_row.dart';

/// UStoryViewModal: Full-screen Instagram-style story viewer.
/// Features:
/// - Horizontal swipe between different users' stories.
/// - Inner tap / timer auto-advance for images per story.
/// - Drag-down-to-dismiss pull gesture.
/// - Long-press to pause timer & hide UI overlays.
/// - Pinned bottom message bar, heart, & share buttons.
class UStoryViewModal extends StatefulWidget {
  const UStoryViewModal({
    super.key,
    required this.stories,
    this.initialStoryIndex = 0,
  });

  final List<UStoryItem> stories;
  final int initialStoryIndex;

  @override
  State<UStoryViewModal> createState() => _UStoryViewModalState();
}

class _UStoryViewModalState extends State<UStoryViewModal> with TickerProviderStateMixin {
  late PageController _userPageController;
  late PageController _imagePageController;
  late AnimationController _timerController;

  int _currentUserIndex = 0;
  int _currentImageIndex = 0;
  bool _isLongPressing = false;
  // NOTE: story like state intentionally removed from here — moved to
  // FeedController.isStoryLiked (RxBool) and consumed via Obx() below.
  // This widget stays StatefulWidget because AnimationController requires
  // TickerProviderStateMixin — a legitimate exception to the GetX-only rule.

  // Drag down to dismiss offset state
  double _dragOffsetY = 0.0;

  @override
  void initState() {
    super.initState();
    _currentUserIndex = widget.initialStoryIndex;
    _userPageController = PageController(initialPage: _currentUserIndex);
    _imagePageController = PageController();

    _timerController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    );

    _timerController.addStatusListener((status) {
      if (status == AnimationStatus.completed && !_isLongPressing) {
        _nextSlide();
      }
    });

    _timerController.forward();
  }

  @override
  void dispose() {
    _userPageController.dispose();
    _imagePageController.dispose();
    _timerController.dispose();
    super.dispose();
  }

  UStoryItem get _currentUser => widget.stories[_currentUserIndex];

  void _nextSlide() {
    if (_currentImageIndex < _currentUser.storyImages.length - 1) {
      // Next image in current user's story
      setState(() {
        _currentImageIndex++;
      });
      _imagePageController.animateToPage(
        _currentImageIndex,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
      );
      _timerController.forward(from: 0.0);
    } else {
      // Next user's story
      _nextUserStory();
    }
  }

  void _previousSlide() {
    if (_currentImageIndex > 0) {
      // Previous image in current user's story
      setState(() {
        _currentImageIndex--;
      });
      _imagePageController.animateToPage(
        _currentImageIndex,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
      );
      _timerController.forward(from: 0.0);
    } else {
      // Previous user's story
      _previousUserStory();
    }
  }

  void _nextUserStory() {
    if (_currentUserIndex < widget.stories.length - 1) {
      setState(() {
        _currentUserIndex++;
        _currentImageIndex = 0;
      });
      _userPageController.animateToPage(
        _currentUserIndex,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
      _imagePageController.jumpToPage(0);
      _timerController.forward(from: 0.0);
    } else {
      Get.back();
    }
  }

  void _previousUserStory() {
    if (_currentUserIndex > 0) {
      setState(() {
        _currentUserIndex--;
        _currentImageIndex = widget.stories[_currentUserIndex].storyImages.length - 1;
      });
      _userPageController.animateToPage(
        _currentUserIndex,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
      _imagePageController.jumpToPage(_currentImageIndex);
      _timerController.forward(from: 0.0);
    } else {
      _timerController.forward(from: 0.0);
    }
  }

  void _handleTapUp(TapUpDetails details) {
    if (_isLongPressing) return;
    final screenWidth = MediaQuery.of(context).size.width;
    if (details.globalPosition.dx < screenWidth * 0.30) {
      _previousSlide();
    } else {
      _nextSlide();
    }
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final bottomInset = mediaQuery.padding.bottom;

    // Calculate pull down scale effect
    final scale = (1.0 - (_dragOffsetY / 1200.0)).clamp(0.82, 1.0);
    final borderRadius = (_dragOffsetY / 10.0).clamp(0.0, 32.0);

    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        onVerticalDragUpdate: (details) {
          if (details.delta.dy > 0 || _dragOffsetY > 0) {
            setState(() {
              _dragOffsetY += details.delta.dy;
              if (_dragOffsetY < 0) _dragOffsetY = 0;
            });
            _timerController.stop();
          }
        },
        onVerticalDragEnd: (details) {
          if (_dragOffsetY > 110.0 || details.velocity.pixelsPerSecond.dy > 700) {
            Get.back();
          } else {
            setState(() {
              _dragOffsetY = 0.0;
            });
            _timerController.forward();
          }
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 50),
          transform: Matrix4.diagonal3Values(scale, scale, 1.0)
            ..setTranslationRaw(0, _dragOffsetY, 0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(borderRadius),
            child: Stack(
              fit: StackFit.expand,
              children: [
                // ── 1. Outer PageView (Instagram Horizontal Swiping between Users) ──
                PageView.builder(
                  controller: _userPageController,
                  physics: const BouncingScrollPhysics(),
                  onPageChanged: (pageIndex) {
                    setState(() {
                      _currentUserIndex = pageIndex;
                      _currentImageIndex = 0;
                    });
                    _imagePageController.jumpToPage(0);
                    _timerController.forward(from: 0.0);
                  },
                  itemCount: widget.stories.length,
                  itemBuilder: (context, userIdx) {
                    final storyItem = widget.stories[userIdx];

                    return GestureDetector(
                      onTapUp: _handleTapUp,
                      onLongPressStart: (_) {
                        setState(() {
                          _isLongPressing = true;
                        });
                        _timerController.stop();
                      },
                      onLongPressEnd: (_) {
                        _timerController.forward();
                        Future.delayed(const Duration(milliseconds: 250), () {
                          if (mounted) {
                            setState(() {
                              _isLongPressing = false;
                            });
                          }
                        });
                      },
                      onLongPressCancel: () {
                        _timerController.forward();
                        if (mounted) {
                          setState(() {
                            _isLongPressing = false;
                          });
                        }
                      },
                      child: PageView.builder(
                        controller: userIdx == _currentUserIndex ? _imagePageController : PageController(),
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: storyItem.storyImages.length,
                        itemBuilder: (context, imgIdx) {
                          return Stack(
                            fit: StackFit.expand,
                            children: [
                              // Story Image
                              Image.asset(
                                storyItem.storyImages[imgIdx],
                                fit: BoxFit.cover,
                                gaplessPlayback: true,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    color: UColors.surface,
                                    child: const Center(
                                      child: Icon(Icons.image, color: UColors.textMuted, size: 60),
                                    ),
                                  );
                                },
                              ),

                              // Vignette Overlay Gradient
                              AnimatedOpacity(
                                duration: const Duration(milliseconds: 200),
                                opacity: _isLongPressing ? 0.0 : 1.0,
                                child: Container(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        Colors.black.withValues(alpha: 0.7),
                                        Colors.transparent,
                                        Colors.black.withValues(alpha: 0.8),
                                      ],
                                      stops: const [0.0, 0.25, 0.82],
                                    ),
                                  ),
                                ),
                              ),
                              ],
                            );
                          },
                        ),
                      );
                    },
                  ),

                  // ── Pause Indicator (center icon, shows on long-press) ──
                  if (_isLongPressing)
                    Center(
                      child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 150),
                        opacity: _isLongPressing ? 1.0 : 0.0,
                        child: Container(
                          width: 64,
                          height: 64,
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.55),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.pause_rounded,
                            color: Colors.white,
                            size: 38,
                          ),
                        ),
                      ),
                    ),

                // ── 2. Positioned Top Header (Progress Indicators & User Profile) ──
                Positioned(
                  top: mediaQuery.padding.top + 8.0,
                  left: 16.0,
                  right: 16.0,
                  child: AnimatedOpacity(
                    duration: const Duration(milliseconds: 200),
                    opacity: _isLongPressing ? 0.0 : 1.0,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Story Slide Progress Bars
                        Row(
                          children: List.generate(_currentUser.storyImages.length, (idx) {
                            return Expanded(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                child: AnimatedBuilder(
                                  animation: _timerController,
                                  builder: (context, child) {
                                    double value = 0.0;
                                    if (idx < _currentImageIndex) {
                                      value = 1.0;
                                    } else if (idx == _currentImageIndex) {
                                      value = _timerController.value;
                                    }
                                    return LinearProgressIndicator(
                                      value: value,
                                      backgroundColor: Colors.white.withValues(alpha: 0.35),
                                      valueColor: const AlwaysStoppedAnimation<Color>(UColors.brightSun),
                                      minHeight: 3.0,
                                      borderRadius: BorderRadius.circular(2.0),
                                    );
                                  },
                                ),
                              ),
                            );
                          }),
                        ),

                        const SizedBox(height: 12.0),

                        // User Info Header
                        Row(
                          children: [
                            // User Avatar with Story Ring
                            Container(
                              width: 38.0,
                              height: 38.0,
                              padding: const EdgeInsets.all(1.5),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: UColors.brightSun,
                                  width: 2.0,
                                ),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(19.0),
                                child: Image.asset(
                                  _currentUser.imagePath,
                                  fit: BoxFit.cover,
                                  gaplessPlayback: true,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10.0),

                            // User Name & Time Ago
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _currentUser.name,
                                  style: const TextStyle(
                                    fontFamily: 'Manrope',
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w700,
                                    color: UColors.softWhite,
                                  ),
                                ),
                                Text(
                                  '${(_currentUserIndex + 1) * 2}h ago',
                                  style: TextStyle(
                                    fontFamily: 'Manrope',
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w400,
                                    color: UColors.softWhite.withValues(alpha: 0.75),
                                  ),
                                ),
                              ],
                            ),

                            const Spacer(),

                            // Close 'X' Button
                            IconButton(
                              onPressed: () => Get.back(),
                              icon: const Icon(
                                Icons.close_rounded,
                                color: UColors.softWhite,
                                size: 26.0,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // ── 3. Positioned Bottom Bar ──
                Positioned(
                  left: 16.0,
                  right: 16.0,
                  bottom: 16.0 + bottomInset,
                  child: AnimatedOpacity(
                    duration: const Duration(milliseconds: 200),
                    opacity: _isLongPressing ? 0.0 : 1.0,
                    child: _currentUser.id == 'you'
                        // ── Owner View: like count + viewers + delete ──
                        ? Row(
                            children: [
                              // Live Like Count Pill
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(24),
                                  border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(Iconsax.heart5, color: UColors.warmCoral, size: 18),
                                    const SizedBox(width: 6),
                                    Text(
                                      '${(_currentUserIndex + 1) * 47}',
                                      style: const TextStyle(fontFamily: 'Manrope', fontSize: 13, fontWeight: FontWeight.w700, color: UColors.softWhite),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 10),
                              // Viewers Pill
                              Expanded(
                                child: Container(
                                  height: 46,
                                  padding: const EdgeInsets.symmetric(horizontal: 14),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.15),
                                    borderRadius: BorderRadius.circular(24),
                                    border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Icon(Iconsax.eye, color: UColors.softWhite, size: 18),
                                      const SizedBox(width: 6),
                                      Text(
                                        '${(_currentUserIndex + 1) * 134} viewers',
                                        style: const TextStyle(fontFamily: 'Manrope', fontSize: 13, fontWeight: FontWeight.w600, color: UColors.softWhite),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              // Delete Story Button
                              GestureDetector(
                                onTap: () => Get.back(),
                                child: Container(
                                  width: 48, height: 48,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.white.withValues(alpha: 0.12),
                                    border: Border.all(color: UColors.dustyBlue.withValues(alpha: 0.5)),
                                  ),
                                  child: const Icon(Iconsax.trash, color: UColors.dustyBlue, size: 20),
                                ),
                              ),
                            ],
                          )
                        // ── Viewer View: Like button with visual toggle ──
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  FeedController.instance.toggleStoryLike();
                                },
                                child: Obx(() {
                                  final isLiked = FeedController.instance.isStoryLiked.value;
                                  return AnimatedContainer(
                                    duration: const Duration(milliseconds: 200),
                                    curve: Curves.easeOutBack,
                                    width: 56, height: 56,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: isLiked
                                          ? UColors.warmCoral.withValues(alpha: 0.25)
                                          : Colors.white.withValues(alpha: 0.15),
                                      border: Border.all(
                                        color: isLiked
                                            ? UColors.warmCoral.withValues(alpha: 0.6)
                                            : Colors.white.withValues(alpha: 0.25),
                                      ),
                                    ),
                                    child: Icon(
                                      isLiked ? Iconsax.heart5 : Iconsax.heart,
                                      color: UColors.warmCoral,
                                      size: 26,
                                    ),
                                  );
                                }),
                              ),
                            ],
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
