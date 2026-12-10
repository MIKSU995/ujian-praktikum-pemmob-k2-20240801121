class RoomBooking {
  final int id;
  final String roomName;
  final String bookerName;
  final String notes;
  final bool isBooked;
  final double latitude;
  final double longitude;

  RoomBooking({
    required this.id,
    required this.roomName,
    required this.bookerName,
    required this.notes,
    required this.isBooked,
    required this.latitude,
    required this.longitude,
  });

  factory RoomBooking.fromJson(Map<String, dynamic> json) {
    return RoomBooking(
      id: json['id'] ?? 0,
      roomName: json['roomName'] ?? json['title'] ?? '',
      bookerName: json['bookerName'] ?? '',
      notes: json['notes'] ?? json['body'] ?? '',
      isBooked: json['isBooked'] ?? false,
      latitude: (json['latitude'] as num?)?.toDouble() ?? -6.178306,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 106.974210,
    );
  }

  Map<String, dynamic> toJson({String nim = '20240801121'}) {
    return {
      'id': id,
      'roomName': roomName,
      'bookerName': bookerName,
      'notes': notes,
      'isBooked': isBooked,
      'latitude': latitude,
      'longitude': longitude,
      'nim': nim,
      'userId': 1,
    };
  }

  RoomBooking copyWith({
    int? id,
    String? roomName,
    String? bookerName,
    String? notes,
    bool? isBooked,
    double? latitude,
    double? longitude,
  }) {
    return RoomBooking(
      id: id ?? this.id,
      roomName: roomName ?? this.roomName,
      bookerName: bookerName ?? this.bookerName,
      notes: notes ?? this.notes,
      isBooked: isBooked ?? this.isBooked,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }

  // Helper Unit Test Ringkasan Reservasi (Ketentuan G.2)
  static int countBookedRooms(List<RoomBooking> rooms) {
    return rooms.where((room) => room.isBooked == true).length;
  }
}