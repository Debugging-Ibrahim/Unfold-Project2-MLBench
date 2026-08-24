import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import '../../../data/repositories/post_repository.dart';
import '../../../data/repositories/user_repository.dart';
import '../../../features/auth/screens/sign_in_screen.dart';
import '../../../utils/local_storage/storage_utillity.dart';
import '../../../utils/popups/snackbars.dart';

/// ProfileController: GetX controller managing UI state for the Profile screen.
/// Saved posts are fetched ONCE in onInit() and refreshed explicitly — not on every build().
/// This prevents the FutureBuilder re-fire flicker when switching Posts ↔ Saved tabs.
class ProfileController extends GetxController {
  static ProfileController get instance => Get.find();

  final RxInt selectedTab = 0.obs; // 0: Posts Grid, 1: Saved Collection
  final RxString selectedPostFilter = 'All'.obs;
  final RxBool isLoadingSaved = false.obs;
  final RxList<UPostModel> savedPosts = <UPostModel>[].obs;

  final List<String> postCategories = const [
    'All', 'Photography', 'Art', 'Travel', 'Fashion', 'Tech', 'Nature', 'Design',
  ];

  @override
  void onInit() {
    super.onInit();
    // Pre-load saved posts once so the Saved tab doesn't re-fetch on every tab switch
    _fetchSavedPosts();
  }

  void selectPostFilter(String filter) => selectedPostFilter.value = filter;

  void changeTab(int index) {
    selectedTab.value = index;
    // If switching to Saved tab and list is empty, refresh
    if (index == 1 && savedPosts.isEmpty) {
      _fetchSavedPosts();
    }
  }

  /// Fetch saved posts from Firestore.
  /// ── Issue B fix ──
  /// Reads savedPost IDs from Firestore directly, NOT from UserController.user.value.savedPosts.
  /// The in-memory copy is the state at login time and won't include posts saved during this session.
  Future<void> _fetchSavedPosts() async {
    try {
      isLoadingSaved.value = true;
      final uid = FirebaseAuth.instance.currentUser?.uid;
      if (uid == null || uid.isEmpty) {
        savedPosts.clear();
        return;
      }
      // Live read from Firestore, not the cached in-memory model
      final freshIds = await UUserRepository.instance.fetchSavedPostIds(uid);
      if (freshIds.isEmpty) {
        savedPosts.clear();
        return;
      }
      final posts = await UPostRepository.instance.fetchSavedPosts(freshIds);
      savedPosts.assignAll(posts);
    } catch (_) {
      // Non-fatal — tab will show empty state
    } finally {
      isLoadingSaved.value = false;
    }
  }

  /// Call this when user saves/unsaves a post from Feed to keep Saved tab fresh.
  Future<void> refreshSavedPosts() => _fetchSavedPosts();

  /// Log out the current user: signs out from Firebase and clears auth session only.
  /// NOTE: 'has_seen_onboarding' is deliberately NOT cleared — logout must never
  /// send the user back to onboarding. Only a fresh app install should show onboarding.
  /// IMPORTANT: Clear only the keys that are actually written at login:
  ///   - 'current_user_profile' (UserController.updateUserProfile)
  ///   - 'user_custom_posts'    (FeedController post cache)
  /// DO NOT clear 'has_seen_onboarding' — it must survive logout.
  Future<void> logout() async {
    try {
      await FirebaseAuth.instance.signOut();
      final storage = ULocalStorage.instance();
      await storage.removeData('current_user_profile');
      await storage.removeData('user_custom_posts');
      // 'has_seen_onboarding' intentionally preserved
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
      // 2. Clear actual session keys, preserve onboarding flag
      final storage = ULocalStorage.instance();
      await storage.removeData('current_user_profile');
      await storage.removeData('user_custom_posts');
      // 3. Navigate to Sign In
      Get.offAll(() => const USignInScreen());
    } catch (e) {
      USnackbars.showError(title: 'Error', message: 'Could not delete account. You may need to re-authenticate.');
    }
  }
}
