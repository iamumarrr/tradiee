class BookingModel {
  final String id;
  final String tradesmanId;
  final String tradesmanName;
  final String tradesmanCategory;
  final String description;
  final DateTime scheduledDate;
  final String timeSlot;
  final String status; // pending, confirmed, completed, cancelled
  final double amount;
  final String address;

  const BookingModel({
    required this.id,
    required this.tradesmanId,
    required this.tradesmanName,
    required this.tradesmanCategory,
    required this.description,
    required this.scheduledDate,
    required this.timeSlot,
    required this.status,
    required this.amount,
    required this.address,
  });

  BookingModel copyWith({String? status}) => BookingModel(
        id: id,
        tradesmanId: tradesmanId,
        tradesmanName: tradesmanName,
        tradesmanCategory: tradesmanCategory,
        description: description,
        scheduledDate: scheduledDate,
        timeSlot: timeSlot,
        status: status ?? this.status,
        amount: amount,
        address: address,
      );
}