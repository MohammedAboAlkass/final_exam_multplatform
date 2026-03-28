import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';

import 'app/bindings/initial_binding.dart';
import 'app/routes/app_pages.dart';
import 'app/routes/app_routes.dart';
import 'modules/settings/settings_controller.dart';
import 'app/translations/app_translations.dart';
import 'data/services/hive_storage_service.dart';
import 'modules/bookings/bookings_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final storage = HiveStorageService();
  await storage.init();
  Get.put<HiveStorageService>(storage, permanent: true);

  Get.put<SettingsController>(
    SettingsController(storage),
    permanent: true,
  );

  Get.put<BookingsController>(
    BookingsController(storage),
    permanent: true,
  );

  runApp(const FinalExamApp());
}

class FinalExamApp extends StatelessWidget {
  const FinalExamApp({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = Get.find<SettingsController>();
    return Obx(
      () => GetMaterialApp(
        title: 'app_title'.tr,
        debugShowCheckedModeBanner: false,
        translations: AppTranslations(),
        locale: Locale(settings.localeCode.value),
        fallbackLocale: const Locale('ar'),
        supportedLocales: const [Locale('ar'), Locale('en')],
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        theme: ThemeData(
          colorSchemeSeed: Colors.teal,
          useMaterial3: true,
          brightness: Brightness.light,
        ),
        darkTheme: ThemeData(
          colorSchemeSeed: Colors.teal,
          useMaterial3: true,
          brightness: Brightness.dark,
        ),
        themeMode: settings.isDark.value ? ThemeMode.dark : ThemeMode.light,
        initialRoute: AppRoutes.login,
        initialBinding: InitialBinding(),
        getPages: AppPages.routes,
      ),
    );
  }
}
