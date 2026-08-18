import 'package:get/get.dart';

/// ExploreController: GetX controller managing UI state for the Explore screen.
class ExploreController extends GetxController {
  static ExploreController get instance => Get.find();

  final RxString selectedCategory = 'All'.obs;
  final RxString searchQuery = ''.obs;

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

  void selectCategory(String category) {
    selectedCategory.value = category;
  }
}
