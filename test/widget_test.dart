import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:home_banco/main.dart';

void main() {
  for (final width in [320.0, 390.0, 430.0]) {
    testWidgets('home sem estouro de layout em ${width.toInt()} px',
        (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = Size(width, 844);
      addTearDown(tester.view.reset);
      await tester.pumpWidget(const BankApp());
      expect(find.text('Saldo disponível na conta'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
