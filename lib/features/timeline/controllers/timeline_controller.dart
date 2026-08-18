import 'package:get/get.dart';

/// TimelineController: GetX controller managing UI state for the Timeline screen.
class TimelineController extends GetxController {
  static TimelineController get instance => Get.find();

  final RxString activeFilter = 'All'.obs;

  final List<String> filters = const ['All', 'My Posts', 'Bookmarks'];

  void selectFilter(String filter) {
    activeFilter.value = filter;
  }
}
