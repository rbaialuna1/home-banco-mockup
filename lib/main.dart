import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';

import 'icons.dart';

// Tokens do protótipo (Simple Design System).
const _ink = Color(0xFF1E1E1E);
const _muted = Color(0xFF757575);
const _brand = Color(0xFF2C2C2C);
const _onBrand = Color(0xFFF5F5F5);
const _surface = Color(0xFFFFFFFF);
const _page = Color(0xFFF5F5F5);
const _border = Color(0xFFD9D9D9);
const _buttonFill = Color(0xFFE3E3E3);
const _buttonBorder = Color(0xFF767676);

TextStyle _text(
  double size, {
  FontWeight weight = FontWeight.w400,
  double height = 1.4,
  double spacing = 0,
  Color color = _ink,
}) =>
    TextStyle(
      fontFamily: 'Inter',
      fontSize: size,
      fontWeight: weight,
      fontVariations: [FontVariation('wght', weight.value.toDouble())],
      height: height,
      letterSpacing: spacing,
      color: color,
      leadingDistribution: TextLeadingDistribution.even,
    );

final _body = _text(16);
final _strong = _text(16, weight: FontWeight.w600);
final _section = _text(20, height: 1.2);
final _heading =
    _text(24, weight: FontWeight.w600, height: 1.2, spacing: -0.48);

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Mantém a árvore de acessibilidade disponível para leitores de tela.
  SemanticsBinding.instance.ensureSemantics();
  runApp(const BankApp());
}

class BankApp extends StatelessWidget {
  const BankApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Home do banco – protótipo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(fontFamily: 'Inter', scaffoldBackgroundColor: _page),
        home: const HomeScreen(),
      );
}

/// Tela estática: os botões são apenas visuais e não têm ação.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) => const ColoredBox(
        color: Color(0xFFE6E6E6),
        child: Center(
          child: SizedBox(
            width: 430,
            child: Scaffold(
              body: SafeArea(
                bottom: false,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _Header(),
                      Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: 16, vertical: 24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          spacing: 24,
                          children: [
                            _Balance(),
                            _Shortcuts(),
                            _CreditBanner(),
                            _Benefits(),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              bottomNavigationBar: _BottomNav(),
            ),
          ),
        ),
      );
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) => Container(
        color: _surface,
        padding: const EdgeInsets.all(16),
        child: Row(
          spacing: 12,
          children: [
            ExcludeSemantics(
              child: Container(
                width: 48,
                height: 48,
                alignment: Alignment.center,
                decoration:
                    const BoxDecoration(color: _brand, shape: BoxShape.circle),
                child: Text('M',
                    textScaler: TextScaler.noScaling,
                    style: _text(24, height: 1.2, color: _onBrand)),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Olá,', style: _text(16, color: _muted)),
                  Text('Maria', style: _heading),
                ],
              ),
            ),
            const _HeaderAction('Avisos', AppIcon.bell),
            const _HeaderAction('Ajuda', AppIcon.chat),
          ],
        ),
      );
}

class _HeaderAction extends StatelessWidget {
  const _HeaderAction(this.label, this.icon);

  final String label;
  final AppIcon icon;

  @override
  Widget build(BuildContext context) => Semantics(
        button: true,
        child: MergeSemantics(
          child: ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 56),
            child: Column(
              spacing: 4,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: _page,
                    shape: BoxShape.circle,
                    border: Border.all(color: _border),
                  ),
                  child: LineIcon(icon, color: _ink),
                ),
                Text(label, style: _body),
              ],
            ),
          ),
        ),
      );
}

BoxDecoration _cardDecoration() => BoxDecoration(
      color: _surface,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: _border),
    );

class _Balance extends StatelessWidget {
  const _Balance();

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(16),
        decoration: _cardDecoration(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 12,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 4,
              children: [
                Text('Saldo disponível na conta', style: _body),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text('R\$ 2.450,80',
                      style: _text(48,
                          weight: FontWeight.w700,
                          height: 1.2,
                          spacing: -0.96)),
                ),
              ],
            ),
            const _Button('Ver extrato da conta', icon: AppIcon.file),
          ],
        ),
      );
}

class _Button extends StatelessWidget {
  const _Button(this.label, {this.icon});

  final String label;
  final AppIcon? icon;

  @override
  Widget build(BuildContext context) => Semantics(
        button: true,
        child: MergeSemantics(
          child: Container(
            constraints: const BoxConstraints(minHeight: 48),
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              color: _buttonFill,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: _buttonBorder),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 8,
              children: [
                if (icon != null) LineIcon(icon!, color: _ink),
                Flexible(
                  child: Text(label,
                      textAlign: TextAlign.center,
                      style: _text(16, height: 1)),
                ),
              ],
            ),
          ),
        ),
      );
}

class _Titled extends StatelessWidget {
  const _Titled(this.title, this.child);

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          Semantics(header: true, child: Text(title, style: _section)),
          child,
        ],
      );
}

class _Shortcuts extends StatelessWidget {
  const _Shortcuts();

  static Widget _row(Widget left, Widget right) => IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 12,
          children: [Expanded(child: left), Expanded(child: right)],
        ),
      );

  @override
  Widget build(BuildContext context) => _Titled(
        'O que você quer fazer?',
        Column(
          spacing: 12,
          children: [
            _row(const _Shortcut('Área Pix', AppIcon.zap),
                const _Shortcut('Pagar contas', AppIcon.bill)),
            _row(const _Shortcut('Recarga de celular', AppIcon.phone),
                const _Shortcut('Empréstimos', AppIcon.money)),
          ],
        ),
      );
}

class _Shortcut extends StatelessWidget {
  const _Shortcut(this.label, this.icon);

  final String label;
  final AppIcon icon;

  @override
  Widget build(BuildContext context) => Semantics(
        button: true,
        child: MergeSemantics(
          child: Container(
            constraints: const BoxConstraints(minHeight: 116),
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            decoration: _cardDecoration(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 12,
              children: [
                LineIcon(icon, color: _ink),
                Text(label, style: _strong),
              ],
            ),
          ),
        ),
      );
}

class _CreditBanner extends StatelessWidget {
  const _CreditBanner();

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: _brand,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 16,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8,
              children: [
                Semantics(
                  header: true,
                  child: Text('Crédito do Trabalhador',
                      style: _strong.copyWith(color: _onBrand)),
                ),
                Text('Valor pré-aprovado para você de até',
                    style: _body.copyWith(color: _onBrand)),
                Text('R\$ 8.500,00',
                    style: _heading.copyWith(color: _onBrand)),
              ],
            ),
            Column(
              spacing: 12,
              children: [
                for (final item in const [
                  'A parcela é descontada direto do salário',
                  'Você escolhe em quantas vezes pagar',
                  'Simular é grátis e não fecha contrato',
                ])
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 12,
                    children: [
                      const LineIcon(AppIcon.check, color: _onBrand),
                      Expanded(
                        child: Text(item,
                            style: _body.copyWith(color: _onBrand)),
                      ),
                    ],
                  ),
              ],
            ),
            const _Button('Simular empréstimo'),
            Text(
                'O valor depende de análise. O empréstimo tem cobrança de juros.',
                style: _text(14, color: _onBrand)),
          ],
        ),
      );
}

class _Benefits extends StatelessWidget {
  const _Benefits();

  @override
  Widget build(BuildContext context) => _Titled(
        'Meus benefícios',
        Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: _border,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: _border),
          ),
          child: const Column(
            spacing: 1,
            children: [
              _Benefit('Desconto no gás de cozinha',
                  'Para quem usa o cartão da bandeira Elo', AppIcon.drop),
              _Benefit(
                  'Seguro para o celular',
                  'Proteção em caso de roubo ou quebra, se você contratar',
                  AppIcon.shield),
              _Benefit(
                  'Desconto em farmácias',
                  'Pague menos em remédios nas lojas parceiras',
                  AppIcon.percent),
            ],
          ),
        ),
      );
}

class _Benefit extends StatelessWidget {
  const _Benefit(this.title, this.description, this.icon);

  final String title;
  final String description;
  final AppIcon icon;

  @override
  Widget build(BuildContext context) => MergeSemantics(
        child: Container(
          color: _surface,
          padding: const EdgeInsets.all(16),
          child: Row(
            spacing: 12,
            children: [
              Container(
                width: 48,
                height: 48,
                alignment: Alignment.center,
                decoration:
                    const BoxDecoration(color: _page, shape: BoxShape.circle),
                child: LineIcon(icon, color: _ink),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 4,
                  children: [
                    Text(title, style: _strong),
                    Text(description, style: _body),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
}

class _BottomNav extends StatelessWidget {
  const _BottomNav();

  @override
  Widget build(BuildContext context) => Container(
        decoration: const BoxDecoration(
          color: _surface,
          border: Border(top: BorderSide(color: _border)),
        ),
        child: const SafeArea(
          top: false,
          child: Padding(
            padding: EdgeInsets.fromLTRB(8, 11, 8, 12),
            child: Row(
              children: [
                _NavItem('Início', AppIcon.home, selected: true),
                _NavItem('Cartões', AppIcon.card),
                _NavItem('Investimentos', AppIcon.trend),
                _NavItem('Menu', AppIcon.menu),
              ],
            ),
          ),
        ),
      );
}

class _NavItem extends StatelessWidget {
  const _NavItem(this.label, this.icon, {this.selected = false});

  final String label;
  final AppIcon icon;
  final bool selected;

  @override
  Widget build(BuildContext context) => Expanded(
        child: Semantics(
          button: true,
          selected: selected,
          child: MergeSemantics(
            child: SizedBox(
              height: 64,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 4,
                children: [
                  Container(
                    width: 64,
                    height: 32,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: selected ? _brand : null,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child:
                        LineIcon(icon, color: selected ? _onBrand : _ink),
                  ),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(label,
                        style: _text(14,
                            weight:
                                selected ? FontWeight.w600 : FontWeight.w400)),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
}
