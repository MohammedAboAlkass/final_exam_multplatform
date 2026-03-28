import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'settings_controller.dart';

class SettingsPopupView extends GetView<SettingsController> {
  const SettingsPopupView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('language'.tr, style: Get.textTheme.titleSmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ChoiceChip(
                  label: Text('arabic'.tr),
                  selected: controller.localeCode.value == 'ar',
                  onSelected: (v) {
                    if (v) controller.setLocale('ar');
                  },
                ),
                ChoiceChip(
                  label: Text('english'.tr),
                  selected: controller.localeCode.value == 'en',
                  onSelected: (v) {
                    if (v) controller.setLocale('en');
                  },
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text('appearance'.tr, style: Get.textTheme.titleSmall),
            const SizedBox(height: 4),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text('theme_dark'.tr),
              subtitle: Text(
                controller.isDark.value ? 'dark_mode_on'.tr : 'light_mode_on'.tr,
              ),
              value: controller.isDark.value,
              onChanged: (v) => controller.setDarkMode(v),
            ),
          ],
        ),
      ),
    );
  }
}
