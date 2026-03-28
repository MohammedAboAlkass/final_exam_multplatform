import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/models/booking_model.dart';
import '../../data/services/hive_storage_service.dart';

class BookingsController extends GetxController {
  BookingsController(this._storage);

  final HiveStorageService _storage;

  final RxList<BookingModel> bookings = <BookingModel>[].obs;
  final couponField = ''.obs;
  final RxDouble discountPercent = 0.0.obs;

  final couponTextController = TextEditingController();

  List<BookingModel> get visibleBookings =>
      bookings.where((b) => b.showInMyBookings).toList();

  int get visibleCount => visibleBookings.length;

  double get subtotal =>
      visibleBookings.fold<double>(0, (sum, b) => sum + b.price);

  double get totalAfterDiscount =>
      subtotal * (1 - discountPercent.value / 100);

  @override
  void onInit() {
    super.onInit();
    bookings.assignAll(_storage.loadBookings());
  }

  @override
  void onClose() {
    couponTextController.dispose();
    super.onClose();
  }

  Future<void> _persist() async {
    await _storage.saveBookings(bookings.toList());
    update();
  }

  Future<void> addFromHall({
    required String hallId,
    required String hallName,
    required String imageUrl,
    required double rating,
    required double price,
    String locationText = '',
    String categoryLabel = 'HALLS CATEGORY',
  }) async {
    final exists = bookings.any((b) => b.hallId == hallId && b.showInMyBookings);
    if (exists) return;

    bookings.add(
      BookingModel(
        id: '${hallId}_${DateTime.now().microsecondsSinceEpoch}',
        hallId: hallId,
        hallName: hallName,
        imageUrl: imageUrl,
        rating: rating,
        price: price,
        showInMyBookings: true,
        categoryLabel: categoryLabel,
        locationText: locationText,
      ),
    );
    await _persist();
  }

  bool isHallBooked(String hallId) =>
      bookings.any((b) => b.hallId == hallId && b.showInMyBookings);

  Future<void> removeBooking(String id) async {
    bookings.removeWhere((b) => b.id == id);
    await _persist();
  }

  Future<void> updateBooking(BookingModel updated) async {
    final i = bookings.indexWhere((b) => b.id == updated.id);
    if (i >= 0) {
      bookings[i] = updated;
      bookings.refresh();
      await _persist();
    }
  }

  void checkCoupon() {
    final code = couponTextController.text.trim().toUpperCase();
    if (code.isEmpty) {
      discountPercent.value = 0;
      Get.snackbar(
        'Coupon code',
        'Invalid coupon code',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }
    if (code == 'A123') {
      discountPercent.value = 10;
    } else if (code == 'B123') {
      discountPercent.value = 20;
    } else if (code == 'C123') {
      discountPercent.value = 30;
    } else {
      discountPercent.value = 0;
      Get.snackbar(
        'Coupon code',
        'Invalid coupon code',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  void syncCouponField() {
    couponField.value = couponTextController.text;
  }
}
