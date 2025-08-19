class TrainInfo {
  final String number;
  final String name;
  final String source;
  final String destination;
  final String departureTime;
  final String arrivalTime;
  final List<String> days;
  final String status;
  final String liveEta;

  TrainInfo({
    required this.number,
    required this.name,
    required this.source,
    required this.destination,
    required this.departureTime,
    required this.arrivalTime,
    required this.days,
    required this.status,
    required this.liveEta,
  });

  factory TrainInfo.fromJson(Map<String, dynamic> m) => TrainInfo(
        number: m['number'] ?? '',
        name: m['name'] ?? '',
        source: m['source'] ?? '',
        destination: m['destination'] ?? '',
        departureTime: m['departureTime'] ?? '',
        arrivalTime: m['arrivalTime'] ?? '',
        days: (m['days'] as List?)?.map((e) => e.toString()).toList() ?? const [],
        status: m['status'] ?? '',
        liveEta: m['liveETA'] ?? '',
      );
}

class PassengerInfo {
  final String name;
  final int age;
  final String gender;
  final String coach;
  final String berth;
  final String status;
  PassengerInfo({
    required this.name,
    required this.age,
    required this.gender,
    required this.coach,
    required this.berth,
    required this.status,
  });
  factory PassengerInfo.fromJson(Map<String, dynamic> m) => PassengerInfo(
        name: m['name'] ?? '',
        age: (m['age'] is int) ? m['age'] : int.tryParse(m['age']?.toString() ?? '') ?? 0,
        gender: m['gender'] ?? '',
        coach: m['coach'] ?? '',
        berth: m['berth'] ?? '',
        status: m['status'] ?? '',
      );
}

class PnrInfo {
  final String pnr;
  final String trainNumber;
  final String trainName;
  final String from;
  final String to;
  final String bookingStatus;
  final List<PassengerInfo> passengers;
  PnrInfo({
    required this.pnr,
    required this.trainNumber,
    required this.trainName,
    required this.from,
    required this.to,
    required this.bookingStatus,
    required this.passengers,
  });
  factory PnrInfo.fromJson(Map<String, dynamic> m) => PnrInfo(
        pnr: m['pnr'] ?? '',
        trainNumber: m['trainNumber'] ?? '',
        trainName: m['trainName'] ?? '',
        from: m['from'] ?? '',
        to: m['to'] ?? '',
        bookingStatus: m['bookingStatus'] ?? '',
        passengers: (m['passengers'] as List?)?.map((e) => PassengerInfo.fromJson(e)).toList() ?? const [],
      );
}

class FoodItem {
  final String itemId;
  final String itemName;
  final num price;
  FoodItem({required this.itemId, required this.itemName, required this.price});
  factory FoodItem.fromJson(Map<String, dynamic> m) => FoodItem(
        itemId: m['itemId'] ?? '',
        itemName: m['itemName'] ?? '',
        price: m['price'] ?? 0,
      );
}

class FoodVendor {
  final String vendorId;
  final String vendorName;
  final List<String> stations;
  final List<FoodItem> menu;
  final num rating;
  FoodVendor({
    required this.vendorId,
    required this.vendorName,
    required this.stations,
    required this.menu,
    required this.rating,
  });
  factory FoodVendor.fromJson(Map<String, dynamic> m) => FoodVendor(
        vendorId: m['vendorId'] ?? '',
        vendorName: m['vendorName'] ?? '',
        stations: (m['stations'] as List?)?.map((e) => e.toString()).toList() ?? const [],
        menu: (m['menu'] as List?)?.map((e) => FoodItem.fromJson(e)).toList() ?? const [],
        rating: m['rating'] ?? 0,
      );
}

class RefundInfo {
  final String requestId;
  final String pnr;
  final String reason;
  final num amount;
  final String status;
  RefundInfo({required this.requestId, required this.pnr, required this.reason, required this.amount, required this.status});
  factory RefundInfo.fromJson(Map<String, dynamic> m) => RefundInfo(
        requestId: m['requestId'] ?? '',
        pnr: m['pnr'] ?? '',
        reason: m['reason'] ?? '',
        amount: m['amount'] ?? 0,
        status: m['status'] ?? '',
      );
}

class GrievanceInfo {
  final String ticketId;
  final String category;
  final String description;
  final String status;
  GrievanceInfo({required this.ticketId, required this.category, required this.description, required this.status});
  factory GrievanceInfo.fromJson(Map<String, dynamic> m) => GrievanceInfo(
        ticketId: m['ticketId'] ?? '',
        category: m['category'] ?? '',
        description: m['description'] ?? '',
        status: m['status'] ?? '',
      );
}