import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/services/hive_storage_service.dart';

class SettingsController extends GetxController {
  SettingsController(this._storage) {
    _syncFromStorageToStateAndGet();
  }

  final HiveStorageService _storage;

  final RxBool isDark = false.obs;
  final RxString localeCode = 'ar'.obs;

  void _syncFromStorageToStateAndGet() {
    isDark.value = _storage.isDarkMode();
    localeCode.value = _storage.getLocaleCode();
    Get.changeThemeMode(isDark.value ? ThemeMode.dark : ThemeMode.light);
    Get.updateLocale(Locale(localeCode.value));
  }

  Future<void> setDarkMode(bool value) async {
    isDark.value = value;
    await _storage.setDarkMode(value);
    Get.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);
  }

  Future<void> setLocale(String code) async {
    localeCode.value = code;
    await _storage.setLocaleCode(code);
    await Get.updateLocale(Locale(code));
  }
}
