import '../models/product.dart';

const List<String> filterTypes = [
  'Tüm',
  'Telefon',
  'Laptop',
  'Kulaklık',
  'Saat',
  'Tablet',
  'Aksesuar',
  'Ev',
];

String getProductType(Product product) {
  final text = '${product.name} ${product.description}'.toLowerCase();

  if (_containsAny(text, ['iphone', 'phone', 'smartphone'])) {
    return 'Telefon';
  }
  if (_containsAny(text, ['macbook', 'laptop', 'notebook'])) {
    return 'Laptop';
  }
  if (_containsAny(text, [
    'airpods',
    'headphone',
    'headphones',
    'headset',
    'kulaklik',
    'kulaklık',
  ])) {
    return 'Kulaklık';
  }
  if (_containsAny(text, ['watch', 'saat'])) {
    return 'Saat';
  }
  if (_containsAny(text, ['ipad', 'tablet'])) {
    return 'Tablet';
  }
  if (_containsAny(text, ['homepod', 'speaker', 'lamp', 'home'])) {
    return 'Ev';
  }
  if (_containsAny(text, [
    'case',
    'charger',
    'cable',
    'accessory',
    'aksesuar',
  ])) {
    return 'Aksesuar';
  }

  return 'Aksesuar';
}

bool _containsAny(String text, List<String> keywords) {
  for (final keyword in keywords) {
    if (text.contains(keyword)) {
      return true;
    }
  }

  return false;
}
