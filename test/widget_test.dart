import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:wallet_app/main.dart';

void main() {
  testWidgets('Wallet screen shows balance and add money', (tester) async {
    await tester.pumpWidget(const WalletApp());

    expect(find.text('My Wallet'), findsOneWidget);
    expect(find.text('Available Balance'), findsOneWidget);
    expect(find.text('Add Money'), findsOneWidget);
  });
}
