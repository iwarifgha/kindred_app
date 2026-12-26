class Contribution {
  const Contribution({
    required this.causeTitle,
    required this.date,
    required this.reference,
    required this.status,
    this.amount = 0,
    this.causeImage = '',
  });

  final String causeTitle;
  final String date;
  final String reference;
  final String status;
  final double amount;
  final String causeImage;
}
