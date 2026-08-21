import 'package:get/get.dart';
import '../../../data/repositories/user_repository.dart';
import '../../auth/controllers/user_controller.dart';

/// ExploreController: GetX controller managing UI state, username search & interest recommendations for Explore.
class ExploreController extends GetxController {
  static ExploreController get instance => Get.find();

  final RxString selectedCategory = 'All'.obs;
  final RxString searchQuery = ''.obs;
  final RxBool isSearching = false.obs;

  final RxList<UUserModel> searchResults = <UUserModel>[].obs;
  final RxList<UUserModel> recommendedUsers = <UUserModel>[].obs;

  final List<String> categories = const [
    'All',
    'Photography',
    'Art',
    'Travel',
    'Fashion',
    'Tech',
    'Music',
    'Fitness',
  ];

  @override
  void onInit() {
    super.onInit();
    fetchRecommended();
  }

  void selectCategory(String category) {
    selectedCategory.value = category;
  }

  /// Perform username search query
  Future<void> searchUsers(String query) async {
    searchQuery.value = query;
    if (query.trim().isEmpty) {
      searchResults.clear();
      isSearching.value = false;
      return;
    }

    isSearching.value = true;
    final results = await UUserRepository.instance.searchUsersByUsername(query);
    searchResults.assignAll(results);
    isSearching.value = false;
  }

  /// Fetch recommended creators matching current user's interests
  Future<void> fetchRecommended() async {
    final userInterests = UserController.instance.user.value.interests;
    final users = await UUserRepository.instance.fetchRecommendedUsers(userInterests);
    recommendedUsers.assignAll(users);
  }
}
