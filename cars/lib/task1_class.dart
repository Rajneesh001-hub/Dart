

class Car {
  String brand;
  String model;
  int year;

  Car() : brand = 'Toyota', model = 'Camry', year = 2024;
}

void task1() {
  print('=== Task 1: Class ===\n');

  Car car1 = Car();
  print('Brand: ${car1.brand}');
  print('Model: ${car1.model}');
  print('Year: ${car1.year}');
}
