// Task 5: Mixin - Adding extra features to a class

// Mixin: GPS feature
mixin GPS {
  void navigate(String place) {
    print('Going to $place...');
  }
}

// Mixin: Music feature
mixin Music {
  void playSong(String song) {
    print('Playing: $song');
  }
}

// Car uses both mixins
class SmartCar with GPS, Music {
  String brand;

  SmartCar(this.brand);

  void show() {
    print('$brand Smart Car');
  }
}

void task5() {
  print('=== Task 5: Mixin ===\n');

  SmartCar car = SmartCar('Tesla');
  car.show();
  car.navigate('Home');     
  car.playSong('ABC Song'); 
}
