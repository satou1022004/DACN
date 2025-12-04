import 'property.dart';

class Listing {
  final String id;
  final String title;
  final String? description;
  final Property? property;
  final double? price;
  final String? currency;
  final String status;
  final String? thumbnailUrl;

  Listing({
    required this.id,
    required this.title,
    this.description,
    this.property,
    this.price,
    this.currency,
    required this.status,
    this.thumbnailUrl,
  });

  factory Listing.fromJson(Map<String, dynamic> json) {
    final priceJson = json['price'] as Map<String, dynamic>?;
    double? parsedPrice;

    if (priceJson != null) {
      final amountStr = priceJson['amount']?.toString();
      if (amountStr != null) {
        // TODO: tuỳ backend, có thể cần convert từ Wei → ETH/VND
        parsedPrice = double.tryParse(amountStr);
      }
    }

    Property? property;
    if (json['property'] != null && json['property'] is Map<String, dynamic>) {
      property = Property.fromJson(json['property'] as Map<String, dynamic>);
    }

    String? thumbnail;
    if (json['media'] != null &&
        json['media'] is Map<String, dynamic> &&
        (json['media'] as Map<String, dynamic>)['thumbnail'] != null) {
      thumbnail = (json['media'] as Map<String, dynamic>)['thumbnail']
          ?.toString();
    }

    return Listing(
      id: json['_id']?.toString() ?? '',
      title: json['title']?.toString() ??
          json['name']?.toString() ??
          'Unnamed listing',
      description: json['description']?.toString(),
      property: property,
      price: parsedPrice,
      currency: priceJson?['currency']?.toString(),
      status: json['status']?.toString() ?? 'unknown',
      thumbnailUrl: thumbnail,
    );
  }
}
