import 'package:get/get.dart';
import '../../../data/repositories/user_repository.dart';

/// PublicProfileController: Scoped GetX controller for UPublicProfileScreen.
///
/// Each public profile visit gets a **fresh, isolated instance** via a GetX tag
/// equal to the target user's UID. This prevents stale/wrong-instance reads
/// when navigating between different users' profiles (the original crash cause).
///
/// DI pattern:
///   `Get.put(PublicProfileController(snapshot, userId), tag: userId)`
///
/// This means:
///  - User A's profile  → controller tagged "uid_A"
///  - User B's profile  → controller tagged "uid_B"
///  - User A again      → new controller tagged "uid_A" (previous was disposed on pop)
///  - `Get.find<PublicProfileController>(tag: userId)` always returns the correct instance.
class PublicProfileController extends GetxController {
  PublicProfileController({
    required this.userId,
    required UUserModel snapshot,
  }) : liveUser = snapshot.obs;

  /// The target user's UID — stable for the lifetime of this controller instance.
  /// Used by the post grid StreamBuilder; not reactive (it never changes per visit).
  final String userId;

  /// Reactive user model. Seeded with the search-time snapshot for zero-latency
  /// display; replaced with a fresh Firestore document in onInit().
  final Rx<UUserModel> liveUser;

  @override
  void onInit() {
    super.onInit();
    _fetchLiveProfile();
  }

  /// One-time fetch of the live Firestore user document.
  /// On success → replaces the search-time snapshot with current data.
  /// On error → silently keeps the snapshot (non-fatal).
  Future<void> _fetchLiveProfile() async {
    final fresh = await UUserRepository.instance.fetchUserDetails(userId);
    if (fresh != null) {
      liveUser.value = fresh;
    }
    // If null (Firestore error / user deleted): snapshot stays — non-fatal.
  }
}
