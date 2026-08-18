import 'package:get/get.dart';

/// ProfileController: GetX controller managing UI state for the Profile screen.
class ProfileController extends GetxController {
  static ProfileController get instance => Get.find();

  final RxInt selectedTab = 0.obs; // 0: Posts Grid, 1: Saved Collection

  void changeTab(int index) {
    selectedTab.value = index;
  }
}
