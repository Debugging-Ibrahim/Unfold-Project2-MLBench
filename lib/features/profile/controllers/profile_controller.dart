import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import '../../../features/auth/screens/sign_in_screen.dart';
import '../../../utils/local_storage/storage_utillity.dart';
import '../../../utils/popups/snackbars.dart';

/// ProfileController: GetX controller managing UI state for the Profile screen.
class ProfileController extends GetxController {
  static ProfileController get instance => Get.find();

  final RxInt selectedTab = 0.obs; // 0: Posts Grid, 1: Saved Collection
  final RxString selectedPostFilter = 'All'.obs;

  final List<String> postCategories = const [
    'All', 'Photography', 'Art', 'Travel', 'Fashion', 'Tech', 'Nature', 'Design',
  ];

  void selectPostFilter(String filter) => selectedPostFilter.value = filter;

  void changeTab(int index) {
    selectedTab.value = index;
  }

  /// Log out the current user: signs out from Firebase and clears auth session only.
  /// NOTE: 'has_seen_onboarding' is deliberately NOT cleared — logout must never
  /// send the user back to onboarding. Only a fresh app install should show onboarding.
  Future<void> logout() async {
    try {
      await FirebaseAuth.instance.signOut();
      // Only remove auth-specific keys — preserve onboarding flag
      final storage = ULocalStorage.instance();
      await storage.removeData('user_id');
      await storage.removeData('user_token');
      Get.offAll(() => const USignInScreen());
    } catch (e) {
      USnackbars.showError(title: 'Error', message: 'Could not log out. Please try again.');
    }
  }

  /// Delete the current user's account permanently.
  /// Preserves has_seen_onboarding so reinstall is the only way to re-see onboarding.
  Future<void> deleteAccount() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;
      // 1. Delete from Firebase Auth
      await user.delete();
      // 2. Clear only auth keys, not onboarding flag
      final storage = ULocalStorage.instance();
      await storage.removeData('user_id');
      await storage.removeData('user_token');
      // 3. Navigate to Sign In
      Get.offAll(() => const USignInScreen());
    } catch (e) {
      USnackbars.showError(title: 'Error', message: 'Could not delete account. You may need to re-authenticate.');
    }
  }
}
