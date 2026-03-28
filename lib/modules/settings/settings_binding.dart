import 'package:get/get.dart';

import '../../data/services/hive_storage_service.dart';
import 'settings_controller.dart';

class SettingsBinding extends Bindings {
  @override
  void dependencies() {
    if (Get.isRegistered<SettingsController>()) return;
    Get.put<SettingsController>(
      SettingsController(Get.find<HiveStorageService>()),
      permanent: true,
    );
  }
}
