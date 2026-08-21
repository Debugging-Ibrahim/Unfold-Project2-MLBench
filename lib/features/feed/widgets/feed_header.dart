import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/text_strings.dart';
import '../../../utils/popups/snackbars.dart';
import '../../auth/controllers/user_controller.dart';

/// UFeedHeader: Header widget matching reference mockup Image 1.
/// Features greeting, Boldonse "YOUR SOCIAL SPACE" headline, notification bell with unread dot, and messaging button.
class UFeedHeader extends StatelessWidget {
  const UFeedHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Top Greeting Row & Icon Buttons ──
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Left: Dynamic Greeting "Hello, [User] 👋"
            Obx(() {
              final currentUser = UserController.instance.user.value;
              final displayName = currentUser.firstName.isNotEmpty
                  ? currentUser.firstName
                  : currentUser.username;

              return RichText(
                text: TextSpan(
                  style: textTheme.bodyLarge ??
                      const TextStyle(
                        fontFamily: 'Manrope',
                        fontSize: 15.0,
                        color: UColors.softWhite,
                      ),
                  children: [
                    const TextSpan(text: UTexts.helloGreeting),
                    TextSpan(
                      text: '$displayName 👋',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        color: UColors.softWhite,
                      ),
                    ),
                  ],
                ),
              );
            }),

            // Right: Notification Bell & Messaging Icon Buttons
            Row(
              children: [
                // Notification Bell with Unread Dot Badge
                GestureDetector(
                  onTap: () {
                    USnackbars.showSuccess(
                      title: UTexts.notifications,
                      message: 'You have 3 new notifications.',
                    );
                  },
                  child: Stack(
                    children: [
                      Container(
                        width: 46.0,
                        height: 46.0,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: UColors.surface, // Blue Slate #222D49
                        ),
                        child: const Icon(
                          Iconsax.notification_1,
                          color: UColors.softWhite,
                          size: 22.0,
                        ),
                      ),
                      Positioned(
                        top: 10.0,
                        right: 12.0,
                        child: Container(
                          width: 8.0,
                          height: 8.0,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: UColors.brightSun, // Bright Sun #FCDB32
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 10.0),

                // Messaging Icon Button (Stretch Goal Target)
                GestureDetector(
                  onTap: () {
                    USnackbars.showWarning(
                      title: 'Messaging',
                      message: 'Direct messaging feature is coming soon!',
                    );
                  },
                  child: Container(
                    width: 46.0,
                    height: 46.0,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: UColors.surface, // Blue Slate #222D49
                    ),
                    child: const Icon(
                      Iconsax.message_text,
                      color: UColors.softWhite,
                      size: 22.0,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),

        const SizedBox(height: 8.0),

        // ── Headline: "YOUR SOCIAL SPACE" in Boldonse Font ──
        Text(
          UTexts.yourSocialSpace,
          style: textTheme.displayMedium ?? const TextStyle(
            fontFamily: 'Boldonse',
            fontSize: 34.0,
            fontWeight: FontWeight.normal,
            height: 1.5,
            color: UColors.softWhite,
            letterSpacing: 0.8,
          ),
        ),
      ],
    );
  }
}

typedef FeedHeader = UFeedHeader;
