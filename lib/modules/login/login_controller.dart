import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/routes/app_routes.dart';
import '../../data/services/hive_storage_service.dart';
import 'login_design_strings.dart';

class LoginController extends GetxController {
  LoginController(this._storage);

  final HiveStorageService _storage;

  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  final isLoading = false.obs;
  final obscurePassword = true.obs;

  void togglePasswordVisibility() {
    obscurePassword.value = !obscurePassword.value;
  }

  @override
  void onClose() {
    usernameController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  Future<void> submitLogin() async {
    final u = usernameController.text.trim();
    final p = passwordController.text.trim();
    if (!_storage.validateCredentials(u, p)) {
      Get.snackbar(
        LoginDesignStrings.snackLoginTitle,
        LoginDesignStrings.invalidCredentials,
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }
    isLoading.value = true;
    try {
      await _storage.saveLoggedInSession(displayName: u);
      Get.offAllNamed(AppRoutes.halls);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> skipAsGuest() async {
    await _storage.saveGuestSession();
    Get.offAllNamed(AppRoutes.halls);
  }
}
