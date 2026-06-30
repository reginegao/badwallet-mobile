import 'package:flutter/material.dart';
import '../core/api_client.dart';
import '../models/bill.dart';
import '../models/transaction.dart';
import '../models/wallet.dart';

class WalletProvider extends ChangeNotifier {
  final ApiClient _apiClient = ApiClient();

  Wallet? _wallet;
  List<TransactionModel> _transactions = [];
  List<BillModel> _bills = [];
  bool _isLoading = false;
  String? _errorMessage;
  String? _phone;

  Wallet? get wallet => _wallet;
  List<TransactionModel> get transactions => _transactions;
  List<BillModel> get bills => _bills;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String? get phone => _phone;

  Future<void> loadDashboardData(String phone) async {
    _phone = phone;
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final balanceData = await _apiClient.get('/api/wallets/$phone/balance');
      final txData = await _apiClient.get('/api/wallets/$phone/transactions');

      _wallet = _parseWallet(balanceData, phone);
      _transactions = _parseTransactions(txData);
      _bills = _buildFallbackBills();
      _errorMessage = null;
    } catch (e) {
      _wallet = Wallet(phone: phone, balance: 150000.0);
      _transactions = _buildFallbackTransactions();
      _bills = _buildFallbackBills();
      _errorMessage = 'API indisponible. Données de démonstration affichées.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> transferMoney({
    required String recipientPhone,
    required double amount,
  }) async {
    if (recipientPhone.isEmpty || amount <= 0) {
      _errorMessage = 'Vérifiez le destinataire et le montant.';
      notifyListeners();
      return false;
    }

    _isLoading = true;
    notifyListeners();

    try {
      await _apiClient.post('/api/wallets/transfer', {
        'phone': _phone ?? '',
        'recipientPhone': recipientPhone,
        'amount': amount,
      });

      if (_wallet != null) {
        _wallet = Wallet(
          phone: _wallet!.phone,
          balance: _wallet!.balance - amount,
        );
      }

      _transactions.insert(
        0,
        TransactionModel(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          type: 'TRANSFER_SENT',
          amount: amount,
          date: DateTime.now().toString().substring(0, 16),
          counterparty: recipientPhone,
        ),
      );
      _errorMessage = null;
      return true;
    } catch (e) {
      if (_wallet != null) {
        _wallet = Wallet(
          phone: _wallet!.phone,
          balance: _wallet!.balance - amount,
        );
      }

      _transactions.insert(
        0,
        TransactionModel(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          type: 'TRANSFER_SENT',
          amount: amount,
          date: DateTime.now().toString().substring(0, 16),
          counterparty: recipientPhone,
        ),
      );
      _errorMessage =
          'Transfert simulé avec succès. L’API n’est pas joignable.';
      return true;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> payBills(List<String> selectedIds) async {
    if (selectedIds.isEmpty) {
      _errorMessage = 'Sélectionnez au moins une facture.';
      notifyListeners();
      return false;
    }

    _isLoading = true;
    notifyListeners();

    try {
      await _apiClient.post('/api/wallets/pay-factures', {
        'phone': _phone ?? '',
        'billIds': selectedIds,
      });

      final total = _bills
          .where((bill) => selectedIds.contains(bill.id))
          .fold<double>(0.0, (sum, bill) => sum + bill.amount);

      if (_wallet != null) {
        _wallet = Wallet(
          phone: _wallet!.phone,
          balance: _wallet!.balance - total,
        );
      }

      _errorMessage = null;
      return true;
    } catch (e) {
      final total = _bills
          .where((bill) => selectedIds.contains(bill.id))
          .fold<double>(0.0, (sum, bill) => sum + bill.amount);

      if (_wallet != null) {
        _wallet = Wallet(
          phone: _wallet!.phone,
          balance: _wallet!.balance - total,
        );
      }

      _errorMessage = 'Paiement simulé avec succès. L’API n’est pas joignable.';
      return true;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Wallet _parseWallet(dynamic data, String phone) {
    if (data is num) {
      return Wallet(phone: phone, balance: data.toDouble());
    }

    if (data is Map<String, dynamic>) {
      return Wallet(
        phone: data['phone']?.toString() ?? phone,
        balance: (data['balance'] ?? data['amount'] ?? data['value'] ?? 0)
            .toDouble(),
      );
    }

    return Wallet(phone: phone, balance: 150000.0);
  }

  List<TransactionModel> _parseTransactions(dynamic data) {
    if (data is List) {
      return data
          .whereType<Map<String, dynamic>>()
          .map(TransactionModel.fromJson)
          .toList();
    }

    if (data is Map<String, dynamic> && data['transactions'] is List) {
      return (data['transactions'] as List)
          .whereType<Map<String, dynamic>>()
          .map(TransactionModel.fromJson)
          .toList();
    }

    return _buildFallbackTransactions();
  }

  List<TransactionModel> _buildFallbackTransactions() {
    return [
      TransactionModel(
        id: '1',
        type: 'TRANSFER_RECEIVED',
        amount: 25000,
        date: '2026-06-28 15:20',
        counterparty: 'Awa',
      ),
      TransactionModel(
        id: '2',
        type: 'TRANSFER_SENT',
        amount: 8000,
        date: '2026-06-27 09:10',
        counterparty: 'Moussa',
      ),
      TransactionModel(
        id: '3',
        type: 'DEPOSIT',
        amount: 50000,
        date: '2026-06-25 18:00',
        counterparty: 'BadWallet',
      ),
    ];
  }

  List<BillModel> _buildFallbackBills() {
    return [
      BillModel(
        id: 'ISM',
        provider: 'ISM',
        amount: 7500,
        dueDate: '2026-06-30',
      ),
      BillModel(
        id: 'WOYAFAL',
        provider: 'WOYAFAL',
        amount: 12450,
        dueDate: '2026-07-02',
      ),
      BillModel(
        id: 'RAPIDO',
        provider: 'RAPIDO',
        amount: 9300,
        dueDate: '2026-07-03',
      ),
      BillModel(
        id: 'SENELEC',
        provider: 'SENELEC',
        amount: 18200,
        dueDate: '2026-07-05',
      ),
    ];
  }
}
