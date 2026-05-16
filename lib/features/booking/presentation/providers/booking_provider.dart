import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/booking_model.dart';

class BookingState {
  final List<BookingModel> bookings;
  final bool isLoading;
  final String? error;

  const BookingState({
    this.bookings = const [],
    this.isLoading = false,
    this.error,
  });

  BookingState copyWith({
    List<BookingModel>? bookings,
    bool? isLoading,
    String? error,
  }) =>
      BookingState(
        bookings: bookings ?? this.bookings,
        isLoading: isLoading ?? this.isLoading,
        error: error,
      );
}

class BookingNotifier extends StateNotifier<BookingState> {
  BookingNotifier() : super(const BookingState()) {
    _loadMock();
  }

  void _loadMock() {
    final now = DateTime.now();
    state = state.copyWith(bookings: [
      BookingModel(
        id: 'b1',
        tradesmanId: 't1',
        tradesmanName: 'John Smith',
        tradesmanCategory: 'Electrician',
        description: 'Fix the circuit breaker and check all powerpoints',
        scheduledDate: now.add(const Duration(days: 2)),
        timeSlot: '9:00 AM – 11:00 AM',
        status: 'confirmed',
        amount: 170,
        address: '12 Oak Street, Sydney NSW',
      ),
      BookingModel(
        id: 'b2',
        tradesmanId: 't2',
        tradesmanName: 'Mike Johnson',
        tradesmanCategory: 'Plumber',
        description: 'Fix leaking tap under kitchen sink',
        scheduledDate: now.subtract(const Duration(days: 5)),
        timeSlot: '2:00 PM – 4:00 PM',
        status: 'completed',
        amount: 150,
        address: '12 Oak Street, Sydney NSW',
      ),
    ]);
  }

  Future<bool> createBooking({
    required String tradesmanId,
    required String tradesmanName,
    required String tradesmanCategory,
    required String description,
    required DateTime scheduledDate,
    required String timeSlot,
    required double amount,
    required String address,
  }) async {
    state = state.copyWith(isLoading: true);
    await Future.delayed(const Duration(seconds: 1));

    final booking = BookingModel(
      id: 'b_${DateTime.now().millisecondsSinceEpoch}',
      tradesmanId: tradesmanId,
      tradesmanName: tradesmanName,
      tradesmanCategory: tradesmanCategory,
      description: description,
      scheduledDate: scheduledDate,
      timeSlot: timeSlot,
      status: 'pending',
      amount: amount,
      address: address,
    );

    state = state.copyWith(
      bookings: [...state.bookings, booking],
      isLoading: false,
    );
    return true;
  }

  void cancelBooking(String id) {
    final updated = state.bookings
        .map((b) => b.id == id ? b.copyWith(status: 'cancelled') : b)
        .toList();
    state = state.copyWith(bookings: updated);
  }
}

final bookingProvider =
    StateNotifierProvider<BookingNotifier, BookingState>(
  (ref) => BookingNotifier(),
);