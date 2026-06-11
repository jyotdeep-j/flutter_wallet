import 'package:flutter/material.dart';

import 'data/wallet_store.dart';
import 'screens/wallet_screen.dart';
import 'theme.dart';

void main() => runApp(const WalletApp());

class WalletApp extends StatelessWidget {
  const WalletApp({super.key});

  @override
  Widget build(BuildContext context) {
    final store = WalletStore();
    return MaterialApp(
      title: 'Wallet Demo',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: WalletScreen(store: store),
    );
  }
}
