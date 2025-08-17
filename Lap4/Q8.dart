class Employee {
  String name;
  String id;

  Employee(this.id, this.name);
}

abstract class payable {
  double calcpay();
}

class FullTime extends Employee implements payable {
  double _pay;
  FullTime(super.id, super.name, this._pay);
  double get pay => _pay;
  set pay(double value) {
    _pay = value;
  }

  @override
  double calcpay() {
    return (pay);
  }
}

class PartTime extends Employee implements payable {
  double numOfHours;
  double _hourspay;
  PartTime(super.id, super.name, this._hourspay, this.numOfHours);
  double get pay => _hourspay;
  set pay(double value) {
    _hourspay = value;
  }

  @override
  double calcpay() {
    return (_hourspay * numOfHours);
  }
}

class Contractor extends Employee implements payable {
  double _Contractorpay;
  Contractor(super.id, super.name, this._Contractorpay);
  double get pay => _Contractorpay;
  set pay(double value) {
    _Contractorpay = value;
  }

  @override
  double calcpay() {
    return (_Contractorpay);
  }
}

void main() {
  FullTime fullTime = FullTime('1111', 'yasmeen', 7500);
  PartTime partTime = PartTime('2222', 'tarek', 1000, 10);
  Contractor contractor = Contractor('3333', 'mariam', 15000);
  print('FullTime is ${fullTime.calcpay()}');
  print('partTime is ${partTime.calcpay()}');
  print('contractor is ${contractor.calcpay()}');
}
