import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants.dart';
import '../../core/wallet_provider.dart';
import '../../models/transaction.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WalletProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Historique'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: provider.transactions.length,
        itemBuilder: (context, index) {
          final item = provider.transactions[index];
          final isCredit = item.isCredit;
          return Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: isCredit ? AppColors.success : AppColors.error,
                child: Icon(
                  isCredit ? Icons.arrow_downward : Icons.arrow_upward,
                  color: Colors.white,
                ),
              ),
              title: Text(item.counterparty ?? 'Transaction'),
              subtitle: Text(item.date),
              trailing: Text(
                '${isCredit ? '+' : '-'}${item.amount.toStringAsFixed(0)} XOF',
                style: TextStyle(
                  color: isCredit ? AppColors.success : AppColors.error,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
