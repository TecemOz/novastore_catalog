class Product {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.rating,
    required this.description,
    required this.icon,
    required this.colorValue,
    this.imageUrl = '',
  });

  final int id;
  final String name;
  final String category;
  final double price;
  final double rating;
  final String description;
  final String icon;
  final int colorValue;
  final String imageUrl;

  String get formattedPrice => '\$${price.toStringAsFixed(2)}';

  factory Product.fromJson(Map<String, dynamic> json) {
    final name = _readString(json, ['name', 'title', 'product_name']);
    final category = _readString(json, ['category']);

    return Product(
      id: _readInt(json['id']),
      name: name.isEmpty ? 'Isimsiz Urun' : name,
      category: category.isEmpty ? 'Teknoloji' : category,
      price: _readDouble(json['price']),
      rating: _readDouble(json['rating'], defaultValue: 4.5),
      description: _readString(json, ['description']).isEmpty
          ? 'Bu urun icin aciklama bulunmuyor.'
          : _readString(json, ['description']),
      imageUrl: _readString(json, ['image', 'image_url']),
      icon: _iconForProduct(name),
      colorValue: _colorForProduct(name),
    );
  }

  static String _readString(Map<String, dynamic> json, List<String> keys) {
    for (final key in keys) {
      final value = json[key];
      if (value != null && value.toString().trim().isNotEmpty) {
        return value.toString().trim();
      }
    }
    return '';
  }

  static int _readInt(Object? value) {
    if (value is int) {
      return value;
    }
    if (value is num) {
      return value.toInt();
    }
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  static double _readDouble(Object? value, {double defaultValue = 0}) {
    if (value is num) {
      return value.toDouble();
    }

    final text = value?.toString() ?? '';
    final cleanedText = text.replaceAll(RegExp(r'[^0-9.,]'), '');
    final normalizedText = _normalizeNumberText(cleanedText);

    return double.tryParse(normalizedText) ?? defaultValue;
  }

  static String _normalizeNumberText(String text) {
    if (text.contains('.') && text.contains(',')) {
      return text.replaceAll(',', '');
    }

    if (text.contains(',')) {
      final parts = text.split(',');
      final lastPart = parts.last;

      if (parts.length > 2 || lastPart.length == 3) {
        return text.replaceAll(',', '');
      }

      return text.replaceAll(',', '.');
    }

    return text;
  }

  static String _iconForProduct(String name) {
    final lowerName = name.toLowerCase();

    if (lowerName.contains('mac') || lowerName.contains('book')) {
      return '💻';
    }
    if (lowerName.contains('ipad')) {
      return '📱';
    }
    if (lowerName.contains('watch')) {
      return '⌚';
    }
    if (lowerName.contains('airpods')) {
      return '🎧';
    }
    if (lowerName.contains('homepod')) {
      return '🔊';
    }

    return '📦';
  }

  static int _colorForProduct(String name) {
    final colors = [
      0xFFE0F2FE,
      0xFFFFEDD5,
      0xFFDCFCE7,
      0xFFFEE2E2,
      0xFFFEF3C7,
      0xFFEDE9FE,
    ];

    return colors[name.length % colors.length];
  }
}
