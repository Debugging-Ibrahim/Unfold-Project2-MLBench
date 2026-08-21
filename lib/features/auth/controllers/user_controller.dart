import 'package:get/get.dart';
import '../../../data/repositories/user_repository.dart';
import '../../../utils/constants/image_strings.dart';
import '../../../utils/local_storage/storage_utillity.dart';

/// UserController: Global GetX controller managing current authenticated user's state.
class UserController extends GetxController {
  static UserController get instance => Get.find();

  // Reactive user profile state
  final Rx<UUserModel> user = UUserModel(
    id: 'user_default',
    username: 'mira_davis',
    firstName: 'Mira',
    lastName: 'Davis',
    gender: 'Female',
    dob: '15/08/1998',
    address: 'New York, USA',
    bio: 'Visual Storyteller | Capturing moments in light & motion ✨',
    profilePicUrl: UImages.onBoardingOrbitHub,
    interests: ['Photography', 'Travel', 'Art', 'Design', 'Music'],
    createdAt: DateTime.now().toIso8601String(),
  ).obs;

  @override
  void onInit() {
    super.onInit();
    loadUserFromStorage();
  }

  /// Load user model saved in local storage
  void loadUserFromStorage() {
    final Map<String, dynamic>? userData =
        ULocalStorage.instance().readData<Map<String, dynamic>>('current_user_profile');

    if (userData != null) {
      user.value = UUserModel.fromMap(userData, userData['id'] ?? 'user_default');
    }
  }

  /// Update current user profile and save to local storage & Firestore
  void updateUserProfile(UUserModel newProfile) {
    user.value = newProfile;
    ULocalStorage.instance().writeData('current_user_profile', newProfile.toJson());
  }

  /// Fetch live user details from Firestore
  Future<void> fetchLiveUserProfile(String uid) async {
    final liveUser = await UUserRepository.instance.fetchUserDetails(uid);
    if (liveUser != null) {
      updateUserProfile(liveUser);
    }
  }
}
