class HallModel {
  HallModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.rating,
    required this.basePrice,
    this.scheduleText = '',
    this.locationText = '',
  });

  final String id;
  final String name;
  final String imageUrl;
  final double rating;
  final double basePrice;
  final String scheduleText;
  final String locationText;
}
