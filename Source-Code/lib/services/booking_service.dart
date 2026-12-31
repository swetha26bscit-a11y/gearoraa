import 'package:flutter/foundation.dart';

import '../models/equipment.dart';

class Booking {
  final String id;
  final Equipment item;
  final DateTime dateTime;
  final String status;

  const Booking({
    required this.id,
    required this.item,
    required this.dateTime,
    required this.status,
  });
}

class BookingService {
  BookingService._();

  static final ValueNotifier<List<Booking>> bookings = ValueNotifier<List<Booking>>(<Booking>[]);

  static Booking reserve(Equipment item) {
    final booking = Booking(
      id: '#BK-${1000 + bookings.value.length + 1}',
      item: item,
      dateTime: DateTime.now(),
      status: 'Reserved',
    );
    bookings.value = [booking, ...bookings.value];
    return booking;
  }
}
