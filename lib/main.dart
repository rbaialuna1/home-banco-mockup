import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';

import 'icons.dart';

part 'menu.dart';

// Tokens do design system Genesis (Bmg), mesmos nomes das variáveis no Figma.
const _textPrimary = Color(0xFF1A1A1A);
const _textSupport = Color(0xFF37404E);
const _textAction = Color(0xFF993D00);
const _action = Color(0xFFFA6300);
const _onAction = Color(0xFFFFFFFF);
const _brand = Color(0xFF462A71);
const _surface = Color(0xFFFFFFFF);
const _page = Color(0xFFF4F5F6);
const _highlight = Color(0xFFFEF0E4);
const _border = Color(0xFFDEE0E3);
const _borderSelectable = Color(0xFF868D98);
const _success = Color(0xFF147963);
const _radius = 20.0;

TextStyle _text(
  double size, {
  FontWeight weight = FontWeight.w400,
  double line = 24,
  Color color = _textPrimary,
}) => TextStyle(
  fontFamily: 'Poppins',
  fontSize: size,
  fontWeight: weight,
  height: line / size,
  letterSpacing: 0,
  color: color,
  leadingDistribution: TextLeadingDistribution.even,
);

// Estilos de texto Bmg/*.
final _body = _text(16);
final _strong = _text(16, weight: FontWeight.w600);
final _legal = _text(14, line: 21);
final _section = _text(20, weight: FontWeight.w600, line: 26);
final _title = _text(26, weight: FontWeight.w600, line: 34);
final _value = _text(30, weight: FontWeight.w700, line: 36);
final _buttonText = _text(18, weight: FontWeight.w600);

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
    theme: ThemeData(
      fontFamily: 'Poppins',
      scaffoldBackgroundColor: _page,
      colorScheme: ColorScheme.fromSeed(seedColor: _action),
    ),
    home: const HomeScreen(),
  );
}

/// Tela estática: os botões são apenas visuais e não têm ação.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) => const ColoredBox(
    color: _border,
    child: Center(
      child: SizedBox(
        width: 430,
        child: Scaffold(
          endDrawer: _MenuDrawer(),
          // O menu abre só pelo botão "Menu".
          endDrawerEnableOpenDragGesture: false,
          drawerScrimColor: Color(0x8C000000),
          body: SafeArea(
            bottom: false,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _Header(),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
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
            decoration: const BoxDecoration(
              color: _brand,
              shape: BoxShape.circle,
            ),
            child: Text(
              'M',
              textScaler: TextScaler.noScaling,
              style: _text(20, weight: FontWeight.w600, color: _onAction),
            ),
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Olá,', style: _text(16, color: _textSupport)),
              Text('Maria', style: _section),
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
  final GIcon icon;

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
              decoration: const BoxDecoration(
                color: _page,
                shape: BoxShape.circle,
              ),
              child: LineIcon(icon, color: _action),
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
  borderRadius: BorderRadius.circular(_radius),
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
              child: Text('R\$ 2.450,80', style: _value),
            ),
          ],
        ),
        const _Button('Ver extrato da conta', icon: AppIcon.statement),
      ],
    ),
  );
}

/// GButton: primário (ação principal) ou secundário.
class _Button extends StatelessWidget {
  const _Button(this.label, {this.icon, this.primary = false});

  final String label;
  final GIcon? icon;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    final foreground = primary ? _onAction : _textAction;
    return Semantics(
      button: true,
      child: MergeSemantics(
        child: Container(
          constraints: const BoxConstraints(minHeight: 56),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          decoration: BoxDecoration(
            color: primary ? _action : _highlight,
            borderRadius: BorderRadius.circular(_radius),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 8,
            children: [
              if (icon != null) LineIcon(icon!, color: foreground),
              Flexible(
                child: Text(
                  label,
                  textAlign: TextAlign.center,
                  style: _buttonText.copyWith(color: foreground),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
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
      children: [
        Expanded(child: left),
        Expanded(child: right),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) => _Titled(
    'O que você quer fazer?',
    Column(
      spacing: 12,
      children: [
        _row(
          const _Shortcut('Área Pix', AppIcon.pix),
          const _Shortcut('Pagar contas', AppIcon.bill),
        ),
        _row(
          const _Shortcut('Recarga de celular', AppIcon.phone),
          const _Shortcut('Empréstimos', AppIcon.loan),
        ),
      ],
    ),
  );
}

class _Shortcut extends StatelessWidget {
  const _Shortcut(this.label, this.icon, {this.singleLine = false});

  final bool singleLine;
  final String label;
  final GIcon icon;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    child: MergeSemantics(
      child: Container(
        constraints: const BoxConstraints(minHeight: 116),
        padding: const EdgeInsets.fromLTRB(12, 16, 12, 8),
        decoration: _cardDecoration().copyWith(
          border: Border.all(color: _borderSelectable),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 12,
          children: [
            LineIcon(icon, color: _action, size: 32),
            if (singleLine)
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(label, style: _strong),
              )
            else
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
      borderRadius: BorderRadius.circular(_radius),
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
              child: Text(
                'Crédito do Trabalhador',
                style: _strong.copyWith(color: _onAction),
              ),
            ),
            Text(
              'Valor pré-aprovado para você de até',
              style: _body.copyWith(color: _onAction),
            ),
            Text('R\$ 8.500,00', style: _section.copyWith(color: _onAction)),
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
                  const LineIcon(AppIcon.check, color: _success),
                  Expanded(
                    child: Text(item, style: _body.copyWith(color: _onAction)),
                  ),
                ],
              ),
          ],
        ),
        const _Button('Simular empréstimo', primary: true),
        Text(
          'O valor depende de análise. O empréstimo tem cobrança de juros.',
          style: _legal.copyWith(color: _onAction),
        ),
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
        borderRadius: BorderRadius.circular(_radius),
        border: Border.all(color: _border),
      ),
      child: const Column(
        spacing: 1,
        children: [
          _Benefit(
            'Desconto no gás de cozinha',
            'Para quem usa o cartão da bandeira Elo',
            AppIcon.gas,
          ),
          _Benefit(
            'Seguro para o celular',
            'Proteção em caso de roubo ou quebra, se você contratar',
            AppIcon.shield,
          ),
          _Benefit(
            'Desconto em farmácias',
            'Pague menos em remédios nas lojas parceiras',
            AppIcon.pharmacy,
          ),
        ],
      ),
    ),
  );
}

class _Benefit extends StatelessWidget {
  const _Benefit(this.title, this.description, this.icon);

  final String title;
  final String description;
  final GIcon icon;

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
            decoration: const BoxDecoration(
              color: _highlight,
              shape: BoxShape.circle,
            ),
            child: LineIcon(icon, color: _action),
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
    child: SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(8, 11, 8, 12),
        child: Row(
          children: [
            const _NavItem('Início', AppIcon.home, selected: true),
            const _NavItem('Cartões', AppIcon.card),
            const _NavItem('Investimentos', AppIcon.invest),
            Builder(
              builder: (context) => _NavItem(
                'Menu',
                AppIcon.menu,
                onTap: Scaffold.of(context).openEndDrawer,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _NavItem extends StatelessWidget {
  const _NavItem(this.label, this.icon, {this.selected = false, this.onTap});

  final VoidCallback? onTap;
  final String label;
  final GIcon icon;
  final bool selected;

  @override
  Widget build(BuildContext context) => Expanded(
    child: Semantics(
      button: true,
      selected: selected,
      child: MergeSemantics(
        child: _Tappable(
          onTap: onTap,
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
                    color: selected ? _highlight : null,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: LineIcon(
                    icon,
                    color: selected ? _action : _textSupport,
                  ),
                ),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    label,
                    style: _legal.copyWith(
                      color: selected ? _textAction : _textSupport,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
