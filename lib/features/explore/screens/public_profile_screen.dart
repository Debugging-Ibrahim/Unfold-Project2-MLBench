import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/repositories/user_repository.dart';
import '../../../utils/constants/colors.dart';

/// Stub UPublicProfileScreen for the feature_feed branch.
/// This is replaced by the full implementation when feature_explore is merged.
/// Navigated to from UPostCard when the user taps a post's avatar.
class UPublicProfileScreen extends StatelessWidget {
  const UPublicProfileScreen({super.key, required this.userId});

  final String userId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: UColors.background,
      appBar: AppBar(
        backgroundColor: UColors.background,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: const Icon(Icons.arrow_back_ios_new_rounded, color: UColors.softWhite),
        ),
      ),
      body: FutureBuilder<UUserModel?>(
        future: UUserRepository.instance.fetchUserDetails(userId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: UColors.brightSun));
          }
          final user = snapshot.data;
          if (user == null) {
            return const Center(
              child: Text('User not found', style: TextStyle(color: UColors.coolGray, fontFamily: 'Manrope')),
            );
          }
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(user.fullName, style: const TextStyle(color: UColors.softWhite, fontFamily: 'Manrope', fontSize: 22, fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                Text(user.handle, style: const TextStyle(color: UColors.brightSun, fontFamily: 'Manrope', fontSize: 14)),
                const SizedBox(height: 12),
                Text('Full profile coming soon', style: TextStyle(color: UColors.coolGray.withValues(alpha: 0.7), fontFamily: 'Manrope', fontSize: 13)),
              ],
            ),
          );
        },
      ),
    );
  }
}
