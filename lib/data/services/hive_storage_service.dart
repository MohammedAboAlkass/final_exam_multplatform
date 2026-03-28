import 'package:hive_flutter/hive_flutter.dart';

import '../models/booking_model.dart';

class HiveStorageService {
  static const _boxAuth = 'auth_box';
  static const _boxBookings = 'bookings_box';
  static const _boxSettings = 'settings_box';

  static const keyUsername = 'stored_username';
  static const keyPassword = 'stored_password';
  static const keySessionUser = 'session_user';
  static const keySessionPhone = 'session_phone';
  static const keyIsGuest = 'is_guest';
  static const keyBookingsJson = 'bookings_json';
  static const keyLocale = 'locale_code';
  static const keyDarkMode = 'is_dark_mode';

  Box<dynamic>? _auth;
  Box<dynamic>? _bookings;
  Box<dynamic>? _settings;

  Future<void> init() async {
    await Hive.initFlutter();
    _auth = await Hive.openBox<dynamic>(_boxAuth);
    _bookings = await Hive.openBox<dynamic>(_boxBookings);
    _settings = await Hive.openBox<dynamic>(_boxSettings);
    await _seedCredentialsIfNeeded();
  }

  Future<void> _seedCredentialsIfNeeded() async {
    if (_auth!.get(keyUsername) == null) {
      await _auth!.put(keyUsername, 'admin');
      await _auth!.put(keyPassword, '123456789');
    }
  }

  bool validateCredentials(String username, String password) {
    final u = _auth!.get(keyUsername) as String?;
    final p = _auth!.get(keyPassword) as String?;
    return u == username && p == password;
  }

  Future<void> saveLoggedInSession({
    required String displayName,
    String? phone,
  }) async {
    await _auth!.put(keySessionUser, displayName);
    await _auth!.put(keyIsGuest, false);
    if (phone != null && phone.isNotEmpty) {
      await _auth!.put(keySessionPhone, phone);
    } else {
      await _auth!.delete(keySessionPhone);
    }
  }

  Future<void> saveGuestSession() async {
    await _auth!.put(keyIsGuest, true);
    await _auth!.delete(keySessionUser);
    await _auth!.delete(keySessionPhone);
  }

  bool get isGuest => _auth!.get(keyIsGuest, defaultValue: true) as bool;

  String? get sessionUserName => _auth!.get(keySessionUser) as String?;

  String? get sessionPhone => _auth!.get(keySessionPhone) as String?;

  Future<void> clearSession() async {
    await _auth!.put(keyIsGuest, true);
    await _auth!.delete(keySessionUser);
    await _auth!.delete(keySessionPhone);
  }

  List<BookingModel> loadBookings() {
    final raw = _bookings!.get(keyBookingsJson, defaultValue: '[]') as String;
    try {
      return BookingModel.listFromJson(raw);
    } catch (_) {
      return [];
    }
  }

  Future<void> saveBookings(List<BookingModel> list) async {
    await _bookings!.put(keyBookingsJson, BookingModel.listToJson(list));
  }

  String getLocaleCode() =>
      _settings!.get(keyLocale, defaultValue: 'ar') as String;

  Future<void> setLocaleCode(String code) async {
    await _settings!.put(keyLocale, code);
  }

  bool isDarkMode() =>
      _settings!.get(keyDarkMode, defaultValue: false) as bool;

  Future<void> setDarkMode(bool value) async {
    await _settings!.put(keyDarkMode, value);
  }
}
