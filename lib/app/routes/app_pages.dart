import 'package:get/get.dart';

import '../../modules/bookings/bookings_binding.dart';
import '../../modules/bookings/bookings_view.dart';
import '../../modules/halls/halls_binding.dart';
import '../../modules/halls/halls_view.dart';
import '../../modules/login/login_binding.dart';
import '../../modules/login/login_view.dart';
import 'app_routes.dart';

class AppPages {
  AppPages._();

  static final routes = <GetPage<dynamic>>[
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: AppRoutes.halls,
      page: () => const HallsView(),
      binding: HallsBinding(),
    ),
    GetPage(
      name: AppRoutes.bookings,
      page: () => const BookingsView(),
      binding: BookingsBinding(),
    ),
  ];
}
