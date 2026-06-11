import 'package:flutter/material.dart';

import '../data/wallet_store.dart';
import '../theme.dart';
import '../utils/formatters.dart';
import '../widgets/balance_card.dart';
import '../widgets/buy_chip.dart';
import '../widgets/transaction_tile.dart';

class WalletScreen extends StatelessWidget {
  final WalletStore store;

  const WalletScreen({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Wallet')),
      body: AnimatedBuilder(
        animation: store,
        builder: (context, _) {
          final txs = store.transactions;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              BalanceCard(
                balanceText: currency.format(store.balance),
                onAddMoney: () => _showAddMoneySheet(context),
              ),
              const SizedBox(height: 20),
              Text('Quick buy (pays from wallet)',
                  style: Theme.of(context).textTheme.titleSmall),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: BuyChip(
                      label: '1 GB · 7 days',
                      price: currency.format(4.50),
                      onTap: () => _buy(context, '1 GB · 7 days', 4.50),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: BuyChip(
                      label: '5 GB · 30 days',
                      price: currency.format(14.50),
                      onTap: () => _buy(context, '5 GB · 30 days', 14.50),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Text(
                'Transaction History',
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              if (txs.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 32),
                  child: Center(child: Text('No transactions yet')),
                )
              else
                ...txs.map((t) => TransactionTile(tx: t)),
            ],
          );
        },
      ),
    );
  }

  void _buy(BuildContext context, String name, double price) {
    final ok = store.buyEsim(name, price);
    _snack(context, ok ? '$name purchased' : 'Not enough balance',
        isError: !ok);
  }

  void _snack(BuildContext context, String msg, {bool isError = false}) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(
        content: Text(msg),
        backgroundColor: isError ? Colors.red.shade600 : null,
        behavior: SnackBarBehavior.floating,
      ));
  }

  void _showAddMoneySheet(BuildContext context) {
    final controller = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 8,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Add Money',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              TextField(
                controller: controller,
                autofocus: true,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  prefixText: '\$ ',
                  hintText: 'Enter amount',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                children: [10, 25, 50, 100]
                    .map((v) => ActionChip(
                          label: Text('\$$v'),
                          onPressed: () => controller.text = v.toString(),
                        ))
                    .toList(),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: kGreen,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () {
                    final amount =
                        double.tryParse(controller.text.trim()) ?? 0;
                    Navigator.pop(ctx);
                    if (amount > 0) {
                      store.addMoney(amount);
                      _snack(context,
                          '${currency.format(amount)} added to wallet');
                    } else {
                      _snack(context, 'Enter a valid amount', isError: true);
                    }
                  },
                  child: const Text('Add to Wallet'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
