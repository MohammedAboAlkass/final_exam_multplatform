import 'package:get/get.dart';

import '../../data/services/hive_storage_service.dart';
import '../bookings/bookings_controller.dart';
import '../settings/settings_binding.dart';
import 'halls_controller.dart';

class HallsBinding extends Bindings {
  @override
  void dependencies() {
    SettingsBinding().dependencies();
    Get.lazyPut<HallsController>(
      () => HallsController(
        Get.find<HiveStorageService>(),
        Get.find<BookingsController>(),
      ),
    );
  }
}
