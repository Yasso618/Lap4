abstract class Bookable {
  void book();
  void cancel();
}

class FlightBooking implements Bookable {
  String flightNumber;
  String airlineCompany;
  String travelHistory;
  FlightBooking(this.flightNumber, this.airlineCompany, this.travelHistory);
  @override
  void book() {
    print('Flight Booked');
  }

  @override
  void cancel() {
    print('Flight Cancelled');
  }
}

class HotelBooking implements Bookable {
  String hotelName;
  String location;
  String roomType;
  HotelBooking(this.hotelName, this.location, this.roomType);
  @override
  void book() {
    print('Hotel Booked');
  }

  @override
  void cancel() {
    print('Hotel Cancelled');
  }
}

class CarRental implements Bookable {
  String carNumber;
  String carCompany;
  String travelHistory;
  CarRental(this.carNumber, this.carCompany, this.travelHistory);
  @override
  void book() {
    print('Car Booked');
  }

  @override
  void cancel() {
    print('Car Cancelled');
  }
}

void main() {
  FlightBooking flightBooking = FlightBooking(
    '7478',
    'EgyptAir',
    '4/8/2025 5:00 PM',
  );
  flightBooking.book();
  flightBooking.cancel();
  HotelBooking hotelBooking = HotelBooking('Marriott', 'Abu Dhabi', 'Deluxe');
  hotelBooking.book();
  hotelBooking.cancel();
  CarRental carRental = CarRental('A123', 'Audi', '4/8/2025 5:00 PM');
  carRental.book();
  carRental.cancel();
}
