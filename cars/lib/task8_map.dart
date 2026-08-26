// Task 8: Map - Store key-value pairs

void task8() {
  print('=== Task 8: Map ===\n');

  // Create a map (key: value)
  Map<String, String> car = {
    'brand': 'Toyota',
    'model': 'Camry',
    'color': 'White',
  };

  // Get values
  print('Brand: ${car['brand']}');
  print('Model: ${car['model']}');
  print('Color: ${car['color']}');

  // Add new item
  car['year'] = '2024';
  print('\nAfter add: $car');

  // Remove item
  car.remove('color');
  print('After remove: $car');

  // Loop through map
  print('\nLoop:');
  car.forEach((key, value) {
    print('  $key → $value');
  });
}
