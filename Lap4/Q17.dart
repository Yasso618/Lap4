abstract class Staff {
  String name;
  Staff(this.name);
  void work();
}

class Doctor extends Staff {
  Doctor(super.name);

  @override
  void work() {
    print('Doctor $name is seeing patients ');
  }
}

class Nurse extends Staff {
  Nurse(super.name);

  @override
  void work() {
    print('Nurse $name is giving medication');
  }
}

class Technician extends Staff {
  Technician(super.name);

  @override
  void work() {
    print('Technician $name is running tests');
  }
}

void main() {
  List<Staff> hospital = [
    Doctor('yasmeen'),
    Nurse('menna'),
    Technician('omar')
  ];
  for (var element in hospital) {
    element.work();
  }
}
