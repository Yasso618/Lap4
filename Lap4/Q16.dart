abstract class Character {
  String name;
  String health;
  String power;
  Character(this.name, this.health, this.power);

  void move();
}

class Warrior extends Character with Swimmable implements Attackable {
  Warrior(super.name, super.health, super.power);

  @override
  void attack() {
    print('Attacking');
  }

  @override
  void move() {
    print('the warrior walking');
  }
}

class Mage extends Character with Flyable, Swimmable implements Attackable {
  Mage(super.name, super.health, super.power);

  @override
  void move() {
    print('the mage walking');
  }

  @override
  void attack() {
    print('Attacking');
  }
}

class Archer extends Character with Flyable implements Attackable {
  Archer(super.name, super.health, super.power);

  @override
  void move() {
    print('the archer walking');
  }

  @override
  void attack() {
    print('Attacking');
  }
}

mixin Flyable {
  void fly() {
    print('Flying');
  }
}

mixin Swimmable {
  void swim() {
    print('Swimming');
  }
}

abstract class Attackable {
  void attack();
}

void main() {
  Warrior warrior = Warrior('Warrior', '100', '100');
  Mage mage = Mage('Mage', '100', '100');
  Archer archer = Archer('Archer', '100', '100');
  warrior.move();
  mage.move();
  archer.move();
  warrior.attack();
  mage.attack();
  archer.attack();
  mage.fly();
  archer.fly();
  warrior.swim();
  mage.swim();
}
