import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../modules/settings/settings_binding.dart';
import '../modules/settings/settings_controller.dart';
import '../modules/settings/settings_popup_view.dart';

Future<void> showSettingsPopup() async {
  SettingsBinding().dependencies();
  final settings = Get.find<SettingsController>();
  await Get.dialog<void>(
    Obx(
      () {
        final _ = settings.localeCode.value;
        return AlertDialog(
          title: Text('settings'.tr),
          content: const SettingsPopupView(),
          actions: [
            TextButton(
              onPressed: Get.back,
              child: Text('close'.tr),
            ),
          ],
        );
      },
    ),
  );
}
