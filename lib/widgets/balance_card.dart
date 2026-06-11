import 'package:flutter/material.dart';

import '../theme.dart';

class BalanceCard extends StatelessWidget {
  final String balanceText;
  final VoidCallback onAddMoney;

  const BalanceCard({
    super.key,
    required this.balanceText,
    required this.onAddMoney,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [kGreen, kGreen.withOpacity(0.75)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Available Balance',
              style: TextStyle(color: Colors.white70, fontSize: 14)),
          const SizedBox(height: 6),
          Text(
            balanceText,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 36,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: kGreen,
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              onPressed: onAddMoney,
              icon: const Icon(Icons.add),
              label: const Text('Add Money'),
            ),
          ),
        ],
      ),
    );
  }
}
