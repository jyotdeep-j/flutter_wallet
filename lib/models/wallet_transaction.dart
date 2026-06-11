enum TxType { credit, debit }

class WalletTransaction {
  final String title;
  final double amount;
  final TxType type;
  final DateTime date;

  WalletTransaction({
    required this.title,
    required this.amount,
    required this.type,
    required this.date,
  });
}
