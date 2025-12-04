class Property {
  final String id;
  final String? code;
  final String? addressText;
  final String? city;
  final String? district;
  final String? ward;
  final double? area;

  Property({
    required this.id,
    this.code,
    this.addressText,
    this.city,
    this.district,
    this.ward,
    this.area,
  });

  factory Property.fromJson(Map<String, dynamic> json) {
    final addressJson = json['address'] as Map<String, dynamic>?;

    String? fullAddress;
    if (addressJson != null) {
      final street = addressJson['street']?.toString() ?? '';
      final ward = addressJson['ward']?.toString() ?? '';
      final district = addressJson['district']?.toString() ?? '';
      final city = addressJson['city']?.toString() ?? '';

      fullAddress = [street, ward, district, city]
          .where((e) => e.isNotEmpty)
          .join(', ');
    }

    return Property(
      id: json['_id']?.toString() ?? '',
      code: json['code']?.toString(),
      addressText: fullAddress,
      city: addressJson?['city']?.toString(),
      district: addressJson?['district']?.toString(),
      ward: addressJson?['ward']?.toString(),
      area: (json['area'] is num) ? (json['area'] as num).toDouble() : null,
    );
  }
}
