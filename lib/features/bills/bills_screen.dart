import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants.dart';
import '../../core/wallet_provider.dart';
import '../../models/bill.dart';

class BillsScreen extends StatefulWidget {
  const BillsScreen({super.key});

  @override
  State<BillsScreen> createState() => _BillsScreenState();
}

class _BillsScreenState extends State<BillsScreen> {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WalletProvider>();
    final selectedBills = provider.bills
        .where((bill) => bill.isSelected)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Paiement de factures'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: provider.bills.length,
        itemBuilder: (context, index) {
          final bill = provider.bills[index];
          return Card(
            child: CheckboxListTile(
              title: Text('${bill.provider} - ${bill.dueDate}'),
              subtitle: Text('${bill.amount.toStringAsFixed(0)} XOF'),
              value: bill.isSelected,
              onChanged: (value) {
                setState(() => bill.isSelected = value ?? false);
              },
            ),
          );
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton(
          onPressed: selectedBills.isEmpty
              ? null
              : () async {
                  final ids = selectedBills.map((bill) => bill.id).toList();
                  final success = await provider.payBills(ids);
                  if (!mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        success ? 'Factures payées' : 'Échec du paiement',
                      ),
                    ),
                  );
                },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
          ),
          child: Text('Payer ${selectedBills.length} facture(s)'),
        ),
      ),
    );
  }
}
