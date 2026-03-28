import 'package:get/get.dart';

import '../../modules/settings/settings_binding.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    SettingsBinding().dependencies();
  }
}
