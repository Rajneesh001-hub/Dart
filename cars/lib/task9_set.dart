// Task 9: Set - Only unique values (no duplicates)

void task9() {
  print('=== Task 9: Set ===\n');

  // Create a set
  Set<String> brands = {'Toyota', 'Honda', 'BMW'};

  // Add brands
  brands.add('Tesla');
  brands.add('Toyota'); // duplicate - won't be added!

  print('Brands: $brands');
  print('Total: ${brands.length}'); // 4 not 5

  // Check if exists
  print('\nHas BMW? ${brands.contains('BMW')}');
  print('Has Ford? ${brands.contains('Ford')}');

  // Loop
  print('\nLoop:');
  for (String brand in brands) {
    print('  - $brand');
  }
}
