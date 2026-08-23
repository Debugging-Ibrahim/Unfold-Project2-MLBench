import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../utils/constants/colors.dart';
import '../../auth/controllers/user_controller.dart';
import '../controllers/profile_controller.dart';

/// UManageProfileScreen: Dedicated Settings screen.
/// Reduced to: Account (Name, Username), Preferences (Notifications only),
/// About (ToS, Privacy, Version), Logout, Delete Account.
class UManageProfileScreen extends StatelessWidget {
  const UManageProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProfileController>();

    return Scaffold(
      backgroundColor: UColors.background,
      appBar: AppBar(
        backgroundColor: UColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: UColors.softWhite, size: 20),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          'Settings',
          style: TextStyle(
            fontFamily: 'Manrope',
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: UColors.softWhite,
          ),
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ── Account Info ──
            _sectionHeader('Account'),
            const SizedBox(height: 12),
            Obx(() {
              final user = UserController.instance.user.value;
              return _infoTile(Iconsax.user, 'Full Name', user.fullName.isNotEmpty ? user.fullName : 'Not set');
            }),
            const SizedBox(height: 10),
            Obx(() {
              final user = UserController.instance.user.value;
              return _infoTile(Iconsax.profile_circle, 'Username', user.handle);
            }),

            const SizedBox(height: 32),

            // ── Preferences ──
            _sectionHeader('Preferences'),
            const SizedBox(height: 12),
            _actionTile(Iconsax.notification, 'Push Notifications', () {}),

            const SizedBox(height: 32),

            // ── About ──
            _sectionHeader('About'),
            const SizedBox(height: 12),
            _actionTile(Iconsax.document_text, 'Terms of Service', () => _showLegalSheet(context, 'Terms of Service', _tosContent)),
            const SizedBox(height: 10),
            _actionTile(Iconsax.security_safe, 'Privacy Policy', () => _showLegalSheet(context, 'Privacy Policy', _privacyContent)),
            const SizedBox(height: 10),
            _infoTile(Iconsax.info_circle, 'App Version', '1.0.0'),

            const SizedBox(height: 36),

            // ── Logout ──
            GestureDetector(
              onTap: () async {
                final confirm = await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    backgroundColor: UColors.surface,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    title: const Text('Log Out', style: TextStyle(fontFamily: 'Manrope', fontWeight: FontWeight.w800, color: UColors.softWhite)),
                    content: const Text('Are you sure you want to log out?', style: TextStyle(fontFamily: 'Manrope', color: UColors.coolGray)),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel', style: TextStyle(fontFamily: 'Manrope', color: UColors.coolGray))),
                      TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Log Out', style: TextStyle(fontFamily: 'Manrope', fontWeight: FontWeight.w700, color: UColors.brightSun))),
                    ],
                  ),
                );
                if (confirm == true) controller.logout();
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 18),
                decoration: BoxDecoration(
                  color: UColors.surface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: UColors.softWhite.withValues(alpha: 0.12)),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Iconsax.logout, color: UColors.softWhite, size: 20),
                    SizedBox(width: 10),
                    Text('Log Out', style: TextStyle(fontFamily: 'Manrope', fontSize: 15, fontWeight: FontWeight.w700, color: UColors.softWhite)),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 14),

            // ── Delete Account ──
            GestureDetector(
              onTap: () async {
                final confirm = await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    backgroundColor: UColors.surface,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    title: const Text('Delete Account?', style: TextStyle(fontFamily: 'Manrope', fontWeight: FontWeight.w800, color: UColors.softWhite)),
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('This action is permanent and cannot be undone.', style: TextStyle(fontFamily: 'Manrope', color: UColors.coolGray, height: 1.4)),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                          decoration: BoxDecoration(color: UColors.background, borderRadius: BorderRadius.circular(12), border: Border.all(color: UColors.brightSun.withValues(alpha: 0.2))),
                          child: const Text('All your posts, followers, and profile data will be permanently removed.', style: TextStyle(fontFamily: 'Manrope', fontSize: 12.5, color: UColors.coolGray, height: 1.4)),
                        ),
                      ],
                    ),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Keep Account', style: TextStyle(fontFamily: 'Manrope', fontWeight: FontWeight.w600, color: UColors.brightSun))),
                      TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Delete', style: TextStyle(fontFamily: 'Manrope', fontWeight: FontWeight.w700, color: UColors.dustyBlue))),
                    ],
                  ),
                );
                if (confirm == true) controller.deleteAccount();
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 18),
                decoration: BoxDecoration(
                  color: UColors.background,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: UColors.dustyBlue.withValues(alpha: 0.35)),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Iconsax.trash, color: UColors.dustyBlue, size: 20),
                    SizedBox(width: 10),
                    Text('Delete Account', style: TextStyle(fontFamily: 'Manrope', fontSize: 15, fontWeight: FontWeight.w700, color: UColors.dustyBlue)),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }

  void _showLegalSheet(BuildContext context, String title, String content) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.75,
        maxChildSize: 0.92,
        minChildSize: 0.4,
        builder: (_, scrollController) => Container(
          decoration: const BoxDecoration(
            color: UColors.surface,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: Column(
            children: [
              const SizedBox(height: 12),
              Container(
                width: 40, height: 4,
                decoration: BoxDecoration(color: UColors.coolGray.withValues(alpha: 0.4), borderRadius: BorderRadius.circular(2)),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(title, style: const TextStyle(fontFamily: 'Manrope', fontSize: 20, fontWeight: FontWeight.w800, color: UColors.softWhite)),
              ),
              const SizedBox(height: 4),
              Container(height: 1, margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 12), color: UColors.surfaceElevated),
              Expanded(
                child: SingleChildScrollView(
                  controller: scrollController,
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 40),
                  child: Text(
                    content,
                    style: const TextStyle(fontFamily: 'Manrope', fontSize: 14, color: UColors.coolGray, height: 1.75),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static const String _tosContent =
      'Welcome to Unfold. By creating an account and using this platform, '
      'you agree to the following terms governing your use of our services.\n\n'
      'Unfold grants you a limited, non-exclusive, non-transferable license to access '
      'and use the app for personal, non-commercial purposes. You agree not to reproduce, '
      'distribute, or create derivative works based on Unfold content without explicit written permission.\n\n'
      'You are solely responsible for all content you post. Content that violates community '
      'standards including but not limited to harassment, misinformation, or illegal material '
      'may be removed and your account may be suspended or terminated.\n\n'
      'We reserve the right to modify these terms at any time. Continued use of the platform '
      'following any changes constitutes your acceptance of the updated terms.\n\n'
      'If you have questions about these terms, please contact our support team through '
      'the official Unfold website.';

  static const String _privacyContent =
      'Your privacy matters to us. This policy explains how Unfold collects, '
      'uses, and protects your personal information.\n\n'
      'We collect information you provide directly, including your name, username, '
      'email address, profile photo, and any content you choose to share on the platform. '
      'We also collect usage data such as interaction patterns and device identifiers '
      'to improve the Unfold experience.\n\n'
      'Your data is never sold to third parties. We may share anonymized, aggregated '
      'data with analytics partners to understand how our platform is being used.\n\n'
      'You have the right to access, correct, or delete your personal data at any time. '
      'Deleting your account permanently removes all associated data from our systems '
      'within 30 days.\n\n'
      'We use industry-standard encryption and security measures to protect your data '
      'from unauthorized access. For any privacy-related inquiries, please reach out '
      'to our dedicated privacy team.';

  Widget _sectionHeader(String title) => Text(
    title,
    style: const TextStyle(fontFamily: 'Manrope', fontSize: 11.5, fontWeight: FontWeight.w700, color: UColors.coolGray, letterSpacing: 1.4),
  );

  Widget _infoTile(IconData icon, String label, String value) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
    decoration: BoxDecoration(color: UColors.surface, borderRadius: BorderRadius.circular(18)),
    child: Row(
      children: [
        Icon(icon, color: UColors.brightSun, size: 20),
        const SizedBox(width: 16),
        Expanded(child: Text(label, style: const TextStyle(fontFamily: 'Manrope', fontSize: 14.5, fontWeight: FontWeight.w600, color: UColors.softWhite))),
        Text(value, style: const TextStyle(fontFamily: 'Manrope', fontSize: 13.5, color: UColors.coolGray)),
      ],
    ),
  );

  Widget _actionTile(IconData icon, String label, VoidCallback onTap) => GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(color: UColors.surface, borderRadius: BorderRadius.circular(18)),
      child: Row(
        children: [
          Icon(icon, color: UColors.brightSun, size: 20),
          const SizedBox(width: 16),
          Expanded(child: Text(label, style: const TextStyle(fontFamily: 'Manrope', fontSize: 14.5, fontWeight: FontWeight.w600, color: UColors.softWhite))),
          const Icon(Icons.arrow_forward_ios_rounded, color: UColors.coolGray, size: 14),
        ],
      ),
    ),
  );
}
