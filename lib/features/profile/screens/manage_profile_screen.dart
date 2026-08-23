import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../utils/constants/colors.dart';
import '../../auth/controllers/user_controller.dart';
import '../controllers/profile_controller.dart';

/// UManageProfileScreen: Dedicated Settings / Manage Profile screen.
/// Covers Account details, Security section, Preferences, Logout and Delete Account.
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
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Account Info ──
            _sectionHeader('Account'),
            const SizedBox(height: 10),
            Obx(() {
              final user = UserController.instance.user.value;
              return _infoTile(Iconsax.user, 'Full Name', user.fullName.isNotEmpty ? user.fullName : '—');
            }),
            _divider(),
            Obx(() {
              final user = UserController.instance.user.value;
              return _infoTile(Iconsax.profile_circle, 'Username', user.handle);
            }),
            _divider(),
            Obx(() {
              final user = UserController.instance.user.value;
              return _infoTile(Iconsax.sms, 'Email', user.username.isNotEmpty ? '••••••@unfold.app' : '—');
            }),

            const SizedBox(height: 28),

            // ── Preferences ──
            _sectionHeader('Preferences'),
            const SizedBox(height: 10),
            _actionTile(Iconsax.notification, 'Push Notifications', () {}),
            _divider(),
            _actionTile(Iconsax.moon, 'Dark Mode', () {}),
            _divider(),
            _actionTile(Iconsax.global, 'Language', () {}),

            const SizedBox(height: 28),

            // ── Privacy & Security ──
            _sectionHeader('Privacy & Security'),
            const SizedBox(height: 10),
            _actionTile(Iconsax.lock, 'Change Password', () {}),
            _divider(),
            _actionTile(Iconsax.eye_slash, 'Private Account', () {}),
            _divider(),
            _actionTile(Iconsax.shield_tick, 'Two-Factor Authentication', () {}),

            const SizedBox(height: 28),

            // ── About ──
            _sectionHeader('About'),
            const SizedBox(height: 10),
            _actionTile(Iconsax.document_text, 'Terms of Service', () {}),
            _divider(),
            _actionTile(Iconsax.security_safe, 'Privacy Policy', () {}),
            _divider(),
            _infoTile(Iconsax.info_circle, 'App Version', '1.0.0'),

            const SizedBox(height: 32),

            // ── Logout ──
            GestureDetector(
              onTap: () async {
                Get.back(); // close settings first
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
                padding: const EdgeInsets.symmetric(vertical: 16),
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

            const SizedBox(height: 12),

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
                padding: const EdgeInsets.symmetric(vertical: 16),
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

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _sectionHeader(String title) => Text(
    title,
    style: const TextStyle(fontFamily: 'Manrope', fontSize: 12, fontWeight: FontWeight.w700, color: UColors.coolGray, letterSpacing: 1.2),
  );

  Widget _divider() => const Divider(color: UColors.surfaceElevated, height: 1, thickness: 0.5, indent: 16);

  Widget _infoTile(IconData icon, String label, String value) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    decoration: BoxDecoration(color: UColors.surface, borderRadius: BorderRadius.circular(16)),
    child: Row(
      children: [
        Icon(icon, color: UColors.brightSun, size: 20),
        const SizedBox(width: 14),
        Expanded(child: Text(label, style: const TextStyle(fontFamily: 'Manrope', fontSize: 14, fontWeight: FontWeight.w600, color: UColors.softWhite))),
        Text(value, style: const TextStyle(fontFamily: 'Manrope', fontSize: 13, color: UColors.coolGray)),
      ],
    ),
  );

  Widget _actionTile(IconData icon, String label, VoidCallback onTap) => GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(color: UColors.surface, borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          Icon(icon, color: UColors.brightSun, size: 20),
          const SizedBox(width: 14),
          Expanded(child: Text(label, style: const TextStyle(fontFamily: 'Manrope', fontSize: 14, fontWeight: FontWeight.w600, color: UColors.softWhite))),
          const Icon(Icons.arrow_forward_ios_rounded, color: UColors.coolGray, size: 14),
        ],
      ),
    ),
  );
}
