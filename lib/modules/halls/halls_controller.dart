import 'package:get/get.dart';

import '../../app/routes/app_routes.dart';
import '../../data/models/hall_model.dart';
import '../../data/services/hive_storage_service.dart';
import '../bookings/bookings_controller.dart';
import 'halls_design_strings.dart';

List<HallModel> get defaultHalls => [
      HallModel(
        id: 'h1',
        name: 'New Music Event on Dubai Botek for Valentine Day',
        imageUrl: 'https://picsum.photos/id/1018/400/240',
        rating: 4.5,
        basePrice: 120,
        scheduleText: '25.12.2020, 08:30 AM',
        locationText: 'Riyadh, Marash Tower',
      ),
      HallModel(
        id: 'h2',
        name: 'Summer Gala Night at Marina Hall',
        imageUrl: 'https://picsum.photos/id/1041/400/240',
        rating: 3.4,
        basePrice: 150,
        scheduleText: '14.02.2021, 07:00 PM',
        locationText: 'Jeddah, Red Sea Front',
      ),
      HallModel(
        id: 'h3',
        name: 'Corporate Summit — Innovation Stage',
        imageUrl: 'https://picsum.photos/id/1060/400/240',
        rating: 4.8,
        basePrice: 100,
        scheduleText: '03.11.2020, 09:00 AM',
        locationText: 'Riyadh, King Fahd Road',
      ),
      HallModel(
        id: 'h4',
        name: 'Wedding Reception — Crystal Ballroom',
        imageUrl: 'https://picsum.photos/id/1076/400/240',
        rating: 4.9,
        basePrice: 200,
        scheduleText: '01.01.2021, 06:30 PM',
        locationText: 'Khobar, Al Olaya',
      ),
      HallModel(
        id: 'h5',
        name: 'Tech Meetup & Networking Lounge',
        imageUrl: 'https://picsum.photos/id/1080/400/240',
        rating: 4.2,
        basePrice: 130,
        scheduleText: '20.06.2020, 05:00 PM',
        locationText: 'Dubai, Business Bay',
      ),
    ];

class HallsController extends GetxController {
  HallsController(this._storage, this._bookings);

  final HiveStorageService _storage;
  final BookingsController _bookings;

  List<HallModel> get halls => defaultHalls;

  String welcomeTitle() {
    if (_storage.isGuest) {
      return 'Hi Guest';
    }
    final name = (_storage.sessionUserName ?? '').trim();
    if (name.isNotEmpty) {
      return 'Hi $name';
    }
    final phone = _storage.sessionPhone;
    if (phone != null && phone.isNotEmpty) {
      return 'Hi $phone';
    }
    return 'Hi';
  }

  String welcomeSubtitle() => HallsDesignStrings.welcomeSubtitle;

  int bookedCount() =>
      _bookings.bookings.where((b) => b.showInMyBookings).length;

  void requireAuthOrRedirect() {
    if (_storage.isGuest) {
      Get.snackbar('login'.tr, 'guest_blocked'.tr, snackPosition: SnackPosition.BOTTOM);
      Get.toNamed(AppRoutes.login);
    }
  }

  Future<void> bookHall(HallModel hall) async {
    if (_storage.isGuest) {
      requireAuthOrRedirect();
      return;
    }
    await _bookings.addFromHall(
      hallId: hall.id,
      hallName: hall.name,
      imageUrl: hall.imageUrl,
      rating: hall.rating,
      price: hall.basePrice,
      locationText: hall.locationText,
      categoryLabel: 'HALLS CATEGORY',
    );
  }

  bool isBooked(String hallId) => _bookings.isHallBooked(hallId);

  void openBookings() {
    if (_storage.isGuest) {
      requireAuthOrRedirect();
      return;
    }
    Get.toNamed(AppRoutes.bookings);
  }
}
