// Task 4: Inheritance - Child class gets everything from parent

// Parent class (base)
class Car {
  String brand;
  String model;

  Car(this.brand, this.model);

  void start() {
    print('$brand $model engine started! 🔊');
  }

  void honk() {
    print('$brand: Beep beep! 🚗');
  }
}

// Child class (inherits from Car)
class ElectricCar extends Car {
  int battery; 

  ElectricCar(String brand, String model, this.battery) : super(brand, model);

  // Override parent method
  @override
  void start() {
    print('$brand $model started silently! ⚡');
  }

  // New method only for ElectricCar
  void charge() {
    battery = 100;
    print('$brand charged! Battery: $battery%');
  }
}

void task4() {
  print('=== Task 4: Inheritance ===\n');

  // Parent class
  Car car = Car('Toyota', 'Camry');
  car.start();
  car.honk();

  // Child class
  ElectricCar tesla = ElectricCar('Tesla', 'Model 3', 80);
  tesla.start(); 
  tesla.honk();   
  tesla.charge(); 
}
