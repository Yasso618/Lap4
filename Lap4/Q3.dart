//q3
class Product {
  final String id;
  final String name;
  double _price;
  final double rating;
  final String image;
  Product(
    this._price, {
    required this.id,
    required this.name,
    required this.rating,
    required this.image,
  });

  double get price => _price;
  set price(double value) {
    _price = value;
  }
}

class CartItem {
  Product product;
  int quantity;
  CartItem({required this.product, required this.quantity});

  double get total => product._price * quantity;
}

class ShoppingCart {
  List<CartItem> items = [];

  void addItem(Product product) {
    if (items.isEmpty) {
      items.add(CartItem(product: product, quantity: 1));
      print('Item added');
      return;
    }
    for (var item in items) {
      if (item.product.id == product.id) {
        item.quantity++;
        print('Item added');
      } else {
        items.add(CartItem(product: product, quantity: 1));
        print('Item added');
      }
    }
    // log('dmfsmfosmcsmc');
  }

  void removeItem(Product product) {
    for (var item in items) {
      if (item.product.id == product.id) {
        if (item.quantity > 1) {
          item.quantity--;
          print('Item removed');
        } else {
          items.remove(CartItem(product: product, quantity: 1));
          print('Item removed');
        }
      } else {
        print('Item  not found');
      }
    }
  }

  void viweCart() {
    for (var item in items) {
      print(item.product.id);
      print(item.product.name);
      print(item.product.price);
      print(item.product.image);
      print(item.product.rating);
      print(item.quantity);
      print('=======================');
    }
  }

  double totalItems() {
    double totalPrice = 0.0;

    for (var item in items) {
      totalPrice += item.total;
    }
    return totalPrice;
  }
}

abstract class DiscountRules {
  double applyDiscount(double total);
}

class DiscountRate extends DiscountRules {
  final double rate;

  DiscountRate({required this.rate});
  @override
  double applyDiscount(double total) {
    return total - (total * rate) / 100;
  }
}

void main() {
  ShoppingCart shoppingCart = ShoppingCart();
  shoppingCart.viweCart();
  shoppingCart.addItem(
    Product(id: '1', name: 'ege', 10.0, image: 'image1.jpg', rating: 4.5),
  );
  shoppingCart.addItem(
    Product(id: '1', name: 'ege', 10.0, image: 'image1.jpg', rating: 4.5),
  );
  shoppingCart.viweCart();
  shoppingCart.removeItem(
    Product(id: '1', name: 'ege', 10.0, image: 'image1.jpg', rating: 4.5),
  );
  shoppingCart.viweCart();

  DiscountRules discount = DiscountRate(rate: .5);
  print(discount.applyDiscount(shoppingCart.totalItems()).toString());
}
