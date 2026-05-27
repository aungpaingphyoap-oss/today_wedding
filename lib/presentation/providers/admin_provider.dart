import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/booking_model.dart';
import '../../data/repositories/booking_repository.dart';

final bookingRepositoryProvider = Provider<BookingRepository>((ref) {
  return BookingRepository();
});

final allBookingsProvider =
    StateNotifierProvider<BookingsNotifier, List<BookingModel>>((ref) {
  return BookingsNotifier(ref.watch(bookingRepositoryProvider));
});

class BookingsNotifier extends StateNotifier<List<BookingModel>> {
  final BookingRepository _repository;

  BookingsNotifier(this._repository) : super([]);

  void addBooking(BookingModel booking) {
    _repository.addBooking(booking);
    state = _repository.getAllBookings();
  }

  void updateStatus(String id, BookingStatus status) {
    _repository.updateBookingStatus(id, status);
    state = _repository.getAllBookings();
  }

  void refresh() {
    state = _repository.getAllBookings();
  }
}
