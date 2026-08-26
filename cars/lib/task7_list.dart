// Task 7: List - Store multiple items

void task7() {
  print('=== Task 7: List ===\n');

  // Create a list of car names
  List<String> cars = ['Toyota', 'Honda', 'BMW', 'Tesla'];

  // Print all cars
  print('All cars: $cars');
  print('First car: ${cars[0]}');
  print('Last car: ${cars[3]}');
  print('Total cars: ${cars.length}');

  // Add a car
  cars.add('Ford');
  print('\nAfter add: $cars');

  // Remove a car
  cars.remove('Honda');
  print('After remove: $cars');

  // Loop through list
  print('\nLoop:');
  for (String car in cars) {
    print('  - $car');
  }
}
