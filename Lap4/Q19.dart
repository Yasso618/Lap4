abstract class InventoryItem {
  String name;
  int quantity;
  double price;

  InventoryItem(this.name, this.quantity, this.price);

  void displayDetails();
}

class Electronics extends InventoryItem {
  Electronics(super.name, super.quantity, super.price);

  @override
  void displayDetails() {
    print('Name: $name');
    print('Quantity: $quantity');
    print('Price: $price');
  }
}

class Furniture extends InventoryItem {
  Furniture(super.name, super.quantity, super.price);

  @override
  void displayDetails() {
    print('Name: $name');
    print('Quantity: $quantity');
    print('Price: $price');
  }
}

void main() {
  Electronics electronics = Electronics('Laptop', 5, 1200.0);
  Furniture furniture = Furniture('Chair', 10, 50.0);
  electronics.displayDetails();
  furniture.displayDetails();
}
