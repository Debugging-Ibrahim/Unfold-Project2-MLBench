import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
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

  /// Log out the current user: signs out from Firebase and clears local storage.
  Future<void> logout() async {
    try {
      await FirebaseAuth.instance.signOut();
      ULocalStorage.instance().clearAll();
      // Navigation is handled by the AppLauncher / auth listener in app.dart
      Get.offAllNamed('/');
    } catch (e) {
      USnackbars.showError(title: 'Error', message: 'Could not log out. Please try again.');
    }
  }

  /// Delete the current user's account permanently.
  Future<void> deleteAccount() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;
      // 1. Delete from Firebase Auth
      await user.delete();
      // 2. Clear local data
      ULocalStorage.instance().clearAll();
      // 3. Navigate away
      Get.offAllNamed('/');
    } catch (e) {
      USnackbars.showError(title: 'Error', message: 'Could not delete account. You may need to re-authenticate.');
    }
  }
}
