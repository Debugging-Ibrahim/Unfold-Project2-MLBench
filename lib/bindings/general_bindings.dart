import 'package:get/get.dart';
import '../data/repositories/authentication_repository.dart';
import '../data/repositories/post_repository.dart';
import '../data/repositories/storage_repository.dart';
import '../data/repositories/user_repository.dart';
import '../features/auth/controllers/user_controller.dart';
import '../features/navigation/controllers/nav_controller.dart';

import '../utils/helpers/network_manager.dart';

/// GeneralBindings: Dependency injection bindings initialized at app startup.
class GeneralBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(UNetworkManager(), permanent: true);
    Get.put(UAuthenticationRepository(), permanent: true);
    Get.put(UUserRepository(), permanent: true);
    Get.put(UStorageRepository(), permanent: true);
    Get.put(UPostRepository(), permanent: true);
    Get.put(UserController(), permanent: true);
    Get.put(NavController(), permanent: true);
  }
}
