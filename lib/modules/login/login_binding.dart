import 'package:get/get.dart';

import '../../data/services/hive_storage_service.dart';
import '../settings/settings_binding.dart';
import 'login_controller.dart';

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    SettingsBinding().dependencies();
    Get.lazyPut<LoginController>(
      () => LoginController(Get.find<HiveStorageService>()),
    );
  }
}
