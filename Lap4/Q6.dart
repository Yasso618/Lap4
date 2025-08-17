import 'dart:developer';

abstract class Vehicle {
  String branding;
  String color;
  String wheel;
  Vehicle({required this.branding, required this.color, required this.wheel});
  void walk();
}

class Car extends Vehicle {
  Car({required super.branding, required super.color, required super.wheel});

  @override
  void walk() {
    log('the Car is walk');
  }
}

class Truck extends Vehicle {
  Truck({required super.branding, required super.color, required super.wheel});

  @override
  void walk() {
    log('the Truck is walk');
  }
}

class Motorbike extends Vehicle {
  Motorbike({
    required super.branding,
    required super.color,
    required super.wheel,
  });

  @override
  void walk() {
    log('the Motorbike is walk');
  }
}

mixin ElectricPowered {
  void charge();
}

class ElectricCar extends Vehicle with ElectricPowered {
  ElectricCar({
    required super.branding,
    required super.color,
    required super.wheel,
  });

  @override
  void walk() {
    log('the Electric Car is walk');
  }

  @override
  void charge() {
    log('the ElectricCar is charge');
  }
}

abstract class Serviceable {
  bool isServiceable(Vehicle vehicle);
}

class CheckVehicle extends Serviceable {
  @override
  bool isServiceable(Vehicle vehicle) {
    if (vehicle.branding == '2016') {
      return true;
    } else {
      return false;
    }
  }
}

void main() {
  CheckVehicle checkVehicle = CheckVehicle();
  if (checkVehicle.isServiceable(
    Car(branding: '2020', color: 'black', wheel: '3'),
  )) {
    log('Serviceable');
  } else {
    log('not Serviceable');
  }
}
