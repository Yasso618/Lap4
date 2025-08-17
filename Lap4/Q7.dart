abstract class MenuItem {
  String name;
  double price;
  MenuItem(this.name, this.price);
  void addOrder();
  void calcTotalPrice();
}

class Beverage extends MenuItem {
  Beverage(super.name, super.price);
  @override
  void addOrder() {
    print('added $name and price is $price');
  }

  @override
  void calcTotalPrice() {
    double tax = price * 0.10;
    double service = price * 0.25;
    double total = price + tax + service;
    print('total price for Beverage =$total');
  }
}

class Meal extends MenuItem {
  Meal(super.name, super.price);
  @override
  void addOrder() {
    print('added $name and price is $price');
  }

  @override
  void calcTotalPrice() {
    double tax = price * 0.10;
    double service = price * 0.25;
    double total = price + tax + service;
    print('total price for meal =$total');
  }
}

void main() {
  List<MenuItem> orders = [];
  orders.add(Beverage('tea', 20));
  orders.add(Meal('pizza', 220));
  for (var item in orders) {
    item.calcTotalPrice();
  }
}
