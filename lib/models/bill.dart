class BillModel {
  final String id;
  final String provider;
  final double amount;
  final String dueDate;
  bool isSelected;

  BillModel({
    required this.id,
    required this.provider,
    required this.amount,
    required this.dueDate,
    this.isSelected = false,
  });
}
