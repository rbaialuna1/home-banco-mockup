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

  for (final width in [320.0, 390.0]) {
    testWidgets('menu abre e fecha em ${width.toInt()} px', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = Size(width, 844);
      addTearDown(tester.view.reset);
      await tester.pumpWidget(const BankApp());
      expect(find.text('Fechar'), findsNothing);

      await tester.tap(find.text('Menu'));
      await tester.pumpAndSettle();
      expect(find.text('Produtos'), findsOneWidget);
      expect(find.text('Novidades'), findsOneWidget);
      expect(find.text('NOVO'), findsOneWidget);
      expect(tester.takeException(), isNull);

      await tester.tap(find.text('Fechar'));
      await tester.pumpAndSettle();
      expect(find.text('Fechar'), findsNothing);
    });
  }
}
