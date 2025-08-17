abstract class Trackable {
  void trackable();
}

class Order {
  String id;
  String custname;
  double price;
  Order(this.custname, this.id, this.price);
}

class OnlineOrder extends Order implements Trackable {
  OnlineOrder(super.custname, super.id, super.price);

  @override
  void trackable() {
    print('order $id for $custname is delivered');
  }
}

class InStoreOrder extends Order implements Trackable {
  InStoreOrder(super.custname, super.id, super.price);

  @override
  void trackable() {
    print('order $id for $custname picked up');
  }
}

void main() {
  OnlineOrder onlineOrder = OnlineOrder('yasmeen', '120r', 150);
  InStoreOrder inStoreOrder = InStoreOrder('menna', '110m', 100);
  onlineOrder.trackable();
  inStoreOrder.trackable();
}
