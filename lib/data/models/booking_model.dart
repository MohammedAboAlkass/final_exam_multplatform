import 'dart:convert';

class BookingModel {
  BookingModel({
    required this.id,
    required this.hallId,
    required this.hallName,
    required this.imageUrl,
    required this.rating,
    required this.price,
    required this.showInMyBookings,
    this.categoryLabel = 'HALLS CATEGORY',
    this.locationText = '',
  });

  final String id;
  final String hallId;
  final String hallName;
  final String imageUrl;
  final double rating;
  double price;
  bool showInMyBookings;
  final String categoryLabel;
  final String locationText;

  Map<String, dynamic> toMap() => {
        'id': id,
        'hallId': hallId,
        'hallName': hallName,
        'imageUrl': imageUrl,
        'rating': rating,
        'price': price,
        'showInMyBookings': showInMyBookings,
        'categoryLabel': categoryLabel,
        'locationText': locationText,
      };

  factory BookingModel.fromMap(Map<String, dynamic> m) => BookingModel(
        id: m['id'] as String,
        hallId: m['hallId'] as String,
        hallName: m['hallName'] as String,
        imageUrl: m['imageUrl'] as String,
        rating: (m['rating'] as num).toDouble(),
        price: (m['price'] as num).toDouble(),
        showInMyBookings: m['showInMyBookings'] as bool,
        categoryLabel: m['categoryLabel'] as String? ?? 'HALLS CATEGORY',
        locationText: m['locationText'] as String? ?? '',
      );

  static String listToJson(List<BookingModel> list) =>
      jsonEncode(list.map((e) => e.toMap()).toList());

  static List<BookingModel> listFromJson(String raw) {
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((e) => BookingModel.fromMap(Map<String, dynamic>.from(e as Map)))
        .toList();
  }
}
