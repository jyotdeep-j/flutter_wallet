import 'package:flutter/foundation.dart';

import '../models/wallet_transaction.dart';

/// In-memory wallet state (no backend). Real app me ye Firestore + Stripe
/// + server functions se connect hota hai.
class WalletStore extends ChangeNotifier {
  double _balance = 25.0;

  final List<WalletTransaction> _transactions = [
    WalletTransaction(
      title: 'Wallet Top-up',
      amount: 25.0,
      type: TxType.credit,
      date: DateTime.now().subtract(const Duration(days: 2)),
    ),
  ];

  double get balance => _balance;

  List<WalletTransaction> get transactions => List.unmodifiable(_transactions);

  /// Add money to wallet (top-up).
  void addMoney(double amount) {
    if (amount <= 0) return;
    _balance += amount;
    _transactions.insert(
      0,
      WalletTransaction(
        title: 'Wallet Top-up',
        amount: amount,
        type: TxType.credit,
        date: DateTime.now(),
      ),
    );
    notifyListeners();
  }

  /// Buy an eSIM from wallet balance. Returns false if not enough balance.
  bool buyEsim(String name, double price) {
    if (_balance < price) return false;
    _balance -= price;
    _transactions.insert(
      0,
      WalletTransaction(
        title: 'eSIM Purchase · $name',
        amount: price,
        type: TxType.debit,
        date: DateTime.now(),
      ),
    );
    notifyListeners();
    return true;
  }
}
