
class Car {
  String brand;
  String model;
  int year;

  Car.defaultCar() : brand = 'Unknown', model = 'Unknown', year = 2024;

  Car(this.brand, this.model, this.year);
  Car.used(this.brand, this.model) : year = 2020;
}

void task2() {
  print('=== Task 2: Constructors ===\n');

  
  Car car1 = Car.defaultCar();
  print('Car1: ${car1.brand} ${car1.model} ${car1.year}');
  
  Car car2 = Car('Honda', 'Civic', 2024);
  print('Car2: ${car2.brand} ${car2.model} ${car2.year}');

  Car car3 = Car.used('Ford', 'Mustang');
  print('Car3: ${car3.brand} ${car3.model} ${car3.year}');
}
