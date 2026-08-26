// Task 3: Methods - Functions inside a class

class Car {
  String brand;
  String model;
  double speed;

  // Constructor
  Car(this.brand, this.model) : speed = 0;

  // Method: Start the car
  void start() {
    print('$brand $model started! 🔊');
  }

  // Method: Stop the car
  void stop() {
    speed = 0;
    print('$brand $model stopped.');
  }

  // Method: Accelerate
  void accelerate(double amount) {
    speed = speed + amount;
    print('$brand speed is now $speed km/h');
  }

  // Method: Show info
  void showInfo() {
    print('Car: $brand $model | Speed: $speed km/h');
  }
}

void task3() {
  print('=== Task 3: Methods ===\n');

  Car car = Car('BMW', 'X5');
  car.showInfo();
  car.start();
  car.accelerate(50);
  car.accelerate(30);
  car.showInfo();
  car.stop();
}
