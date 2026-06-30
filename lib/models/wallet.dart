class Wallet {
  final String phone;
  final double balance;

  Wallet({required this.phone, required this.balance});

  factory Wallet.fromJson(Map<String, dynamic> json) {
    return Wallet(
      phone: json['phone']?.toString() ?? '',
      balance: (json['balance'] ?? 0).toDouble(),
    );
  }
}
