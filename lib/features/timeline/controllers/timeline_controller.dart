import 'package:get/get.dart';
import '../../../data/repositories/post_repository.dart';
import '../../auth/controllers/user_controller.dart';

/// TimelineController: GetX controller managing UI state, user timeline posts & saved posts for Timeline screen.
class TimelineController extends GetxController {
  static TimelineController get instance => Get.find();

  final RxString activeFilter = 'All'.obs;
  final RxBool isLoading = false.obs;

  final RxList<UPostModel> userPosts = <UPostModel>[].obs;
  final RxList<UPostModel> savedPosts = <UPostModel>[].obs;

  final List<String> filters = const ['All', 'My Posts', 'Bookmarks'];

  @override
  void onInit() {
    super.onInit();
    fetchUserTimeline();
  }

  void selectFilter(String filter) {
    activeFilter.value = filter;
  }

  /// Fetch user's own posts & saved posts from Firestore
  Future<void> fetchUserTimeline() async {
    isLoading.value = true;
    try {
      final user = UserController.instance.user.value;
      final posts = await UPostRepository.instance.fetchUserPosts(user.id);
      userPosts.assignAll(posts);

      if (user.savedPosts.isNotEmpty) {
        final saved = await UPostRepository.instance.fetchSavedPosts(user.savedPosts);
        savedPosts.assignAll(saved);
      }
    } catch (e) {
      // Fallback
    } finally {
      isLoading.value = false;
    }
  }
}
