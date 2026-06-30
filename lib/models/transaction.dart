class TransactionModel {
  final String id;
  final String
  type; // ex: "TRANSFER_SENT", "TRANSFER_RECEIVED", "DEPOSIT", "WITHDRAWAL"
  final double amount;
  final String date;
  final String? counterparty;

  TransactionModel({
    required this.id,
    required this.type,
    required this.amount,
    required this.date,
    this.counterparty,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id']?.toString() ?? '',
      type: json['type']?.toString() ?? '',
      amount: (json['amount'] ?? 0).toDouble(),
      date: json['date']?.toString() ?? json['createdAt']?.toString() ?? '',
      counterparty: json['counterparty']?.toString(),
    );
  }

  bool get isCredit => type.contains('RECEIVED') || type.contains('DEPOSIT');
}
