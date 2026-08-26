// Task 6: Interface - Rules a class must follow

// Interface (abstract class = rules)
abstract class Drivable {
  void start();
  void drive();
}

// Car follows Drivable rules
class Car implements Drivable {
  String brand;

  Car(this.brand);

  @override
  void start() {
    print('$brand car started! 🔑');
  }

  @override
  void drive() {
    print('$brand car is driving! 🚗');
  }
}

// Bike follows Drivable rules
class Bike implements Drivable {
  String brand;

  Bike(this.brand);

  @override
  void start() {
    print('$brand bike started! 🏍️');
  }

  @override
  void drive() {
    print('$brand bike is driving! 🏍️');
  }
}

void task6() {
  print('=== Task 6: Interface ===\n');

  Car car = Car('Toyota');
  car.start();
  car.drive();

  Bike bike = Bike('Yamaha');
  bike.start();
  bike.drive();
}
