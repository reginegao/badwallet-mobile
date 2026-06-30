import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:badwallet_mobile/main.dart';

void main() {
  testWidgets('launches the splash screen with the app branding', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const BadWalletApp());
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('BadWallet'), findsOneWidget);
    expect(find.byIcon(Icons.account_balance_wallet), findsOneWidget);
  });
}
