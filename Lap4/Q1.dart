//Q1
class Patient {
  String _name;
  String _address;
  String _mobile;

  Patient(this._name, this._address, this._mobile);

  String get name => _name;
  String get address => _address;
  String get mobile => _mobile;

  set name(String name) => _name = name;
  set address(String address) => _address = address;
  set mobile(String mobile) => _mobile = mobile;
}

class Doctor {
  String name;
  String address;
  String mobile;
  String speciality;
  String dataWork;
  Doctor({
    required this.name,
    required this.address,
    required this.mobile,
    required this.speciality,
    required this.dataWork,
  });
}

class Appointment {
  String date;
  String time;
  String status;
  Patient patient;
  Doctor doctor;
  Appointment({
    required this.date,
    required this.time,
    required this.status,
    required this.patient,
    required this.doctor,
  });
}

class Schedule {
  List<Appointment> appointmentes = [];

  add(Appointment appointmentm) {
    if (appointmentes.contains(appointmentm.doctor.name) &&
        appointmentes.contains(appointmentm.date)) {
      return 'date is exeist';
    } else {
      appointmentes.add(appointmentm);
      return 'date is added';
    }
  }

  remove(Appointment appointmentm) {
    if (appointmentes.contains(appointmentm.doctor.name) &&
        appointmentes.contains(appointmentm.date)) {
      appointmentes.remove(appointmentm);
      return 'date is removed';
    } else {
      return 'date is not exesit';
    }
  }
}

void main() {
  Schedule schedule = Schedule();
  schedule.add(
    Appointment(
      date: '5/2',
      time: '8:00',
      status: 'Pending',
      patient: Patient('yasmeen', 'zagizag', '01500401058'),
      doctor: Doctor(
        name: 'Ahmed',
        address: 'Giza',
        mobile: '01011111111',
        speciality: 'Heart',
        dataWork: '5/2',
      ),
    ),
  );
}
