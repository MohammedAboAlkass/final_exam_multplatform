import 'package:get/get.dart';

import '../settings/settings_binding.dart';

class BookingsBinding extends Bindings {
  @override
  void dependencies() {
    SettingsBinding().dependencies();
  }
}
