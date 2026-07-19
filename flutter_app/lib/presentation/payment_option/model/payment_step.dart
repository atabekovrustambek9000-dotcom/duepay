class PaymentStep {
  final String title;
  final String date;
  final String amount;
  final bool completed;

  PaymentStep({
    required this.title,
    required this.date,
    required this.amount,
    this.completed = false,
  });
}
