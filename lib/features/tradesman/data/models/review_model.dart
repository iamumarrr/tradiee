class ReviewModel {
  final String id;
  final String reviewerName;
  final String reviewerInitials;
  final double rating;
  final String comment;
  final DateTime date;

  const ReviewModel({
    required this.id,
    required this.reviewerName,
    required this.reviewerInitials,
    required this.rating,
    required this.comment,
    required this.date,
  });
}
