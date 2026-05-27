import '../models/booking_model.dart';

class BookingRepository {
  final List<BookingModel> _bookings = [];

  List<BookingModel> getAllBookings() => List.unmodifiable(_bookings);

  void addBooking(BookingModel booking) {
    _bookings.add(booking);
  }

  void updateBookingStatus(String id, BookingStatus status) {
    final index = _bookings.indexWhere((b) => b.id == id);
    if (index != -1) {
      _bookings[index] = _bookings[index].copyWith(status: status);
    }
  }

  BookingModel? getBookingById(String id) {
    try {
      return _bookings.firstWhere((b) => b.id == id);
    } catch (_) {
      return null;
    }
  }

  List<BookingModel> getBookingsByStatus(BookingStatus status) {
    return _bookings.where((b) => b.status == status).toList();
  }
}
