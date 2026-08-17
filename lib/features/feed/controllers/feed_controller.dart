import 'package:get/get.dart';

/// FeedController: GetX controller managing UI state for the Feed/Home screen.
/// Frontend preview mode: Uses local reactive state for demoing like, save, and empty state.
class FeedController extends GetxController {
  static FeedController get instance => Get.find();

  // Reactive Feed State
  final RxBool isLoading = false.obs;
  final RxBool hasFollows = true.obs; // Toggle to false to preview empty state

  // Dummy Post Interactive State
  final RxBool isLiked = false.obs;
  final RxInt likeCount = 72400.obs;
  final RxBool isSaved = false.obs;

  void toggleLike() {
    isLiked.value = !isLiked.value;
    if (isLiked.value) {
      likeCount.value++;
    } else {
      likeCount.value--;
    }
  }

  void toggleSave() {
    isSaved.value = !isSaved.value;
  }

  void toggleHasFollows() {
    hasFollows.value = !hasFollows.value;
  }
}
