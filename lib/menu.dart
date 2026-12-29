part of 'main.dart';

/// Área clicável com retorno visual e foco por teclado.
class _Tappable extends StatelessWidget {
  const _Tappable({required this.child, this.onTap});

  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => onTap == null
      ? child
      : Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(_radius),
            child: child,
          ),
        );
}

/// Menu lateral. Somente o botão "Fechar" tem ação.
class _MenuDrawer extends StatelessWidget {
  const _MenuDrawer();

  static const _groups = <String, List<(String, GIcon)>>{
    'Minha conta': [
      ('Ver extrato', AppIcon.statement),
      ('Dados da conta', AppIcon.user),
      ('Comprovantes', AppIcon.receipt),
      ('Informe de rendimentos', AppIcon.calendar),
    ],
    'Pagamentos': [
      ('Pagar boleto', AppIcon.bill),
      ('Débito automático', AppIcon.repeat),
      ('Recarga de celular', AppIcon.phone),
    ],
    'Área Pix': [
      ('Fazer um Pix', AppIcon.pix),
      ('Receber com Pix', AppIcon.receipt),
      ('Minhas chaves Pix', AppIcon.lock),
      ('Limites do Pix', AppIcon.sliders),
    ],
    'Meus cartões': [
      ('Ver fatura', AppIcon.statement),
      ('Cartão virtual', AppIcon.virtualCard),
      ('Bloquear cartão', AppIcon.lock),
    ],
    'Meus empréstimos': [
      ('Meus contratos', AppIcon.statement),
      ('Simular empréstimo', AppIcon.loan),
      ('Antecipar parcelas', AppIcon.calendar),
    ],
    'Meus investimentos': [
      ('Valor investido', AppIcon.invest),
      ('Começar a investir', AppIcon.plus),
    ],
    'Meus seguros': [
      ('Seguros contratados', AppIcon.shield),
      ('Contratar um seguro', AppIcon.plus),
    ],
    'Segurança': [
      ('Trocar senha', AppIcon.lock),
      ('Aparelhos com acesso', AppIcon.phone),
      ('Avisar perda ou roubo', AppIcon.help),
    ],
    'Ajuda': [
      ('Falar com atendente', AppIcon.chat),
      ('Perguntas frequentes', AppIcon.help),
      ('Encontrar agência', AppIcon.pin),
    ],
  };

  @override
  Widget build(BuildContext context) {
    // Deixa sempre uma faixa da home visível, para tocar e fechar.
    final available = MediaQuery.sizeOf(context).width.clamp(0, 430) - 48;
    return Drawer(
      width: available.clamp(0, 342).toDouble(),
      backgroundColor: _page,
      surfaceTintColor: Colors.transparent,
      shape: const RoundedRectangleBorder(),
      semanticLabel: 'Menu',
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _MenuTitle(),
          Expanded(child: _MenuContent()),
        ],
      ),
    );
  }
}

/// Fica fixo no topo para o "Fechar" estar sempre à vista.
class _MenuTitle extends StatelessWidget {
  const _MenuTitle();

  @override
  Widget build(BuildContext context) => Container(
    color: _surface,
    child: SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
        child: Row(
          spacing: 12,
          children: [
            Expanded(
              child: Semantics(
                header: true,
                child: Text('Menu', style: _title),
              ),
            ),
            Semantics(
              button: true,
              child: MergeSemantics(
                child: _Tappable(
                  onTap: Scaffold.of(context).closeEndDrawer,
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
                          child: const LineIcon(AppIcon.close, color: _action),
                        ),
                        Text('Fechar', style: _body),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _MenuContent extends StatelessWidget {
  const _MenuContent();

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          color: _surface,
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 4,
            children: [
              Text('Maria Silva', style: _strong),
              Text('Agência 0001 · Conta 12345-6', style: _body),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 24,
            children: [
              const _Products(),
              for (final group in _MenuDrawer._groups.entries)
                _Titled(group.key, _MenuList(group.value)),
              const _Button('Sair da conta', icon: AppIcon.logout),
            ],
          ),
        ),
      ],
    ),
  );
}

class _Products extends StatelessWidget {
  const _Products();

  static Widget _tile(String label, GIcon icon) =>
      _Shortcut(label, icon, singleLine: true);

  @override
  Widget build(BuildContext context) => _Titled(
    'Produtos',
    Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 12,
      children: [
        _Shortcuts._row(
          _tile('Conta', AppIcon.user),
          _tile('Cartões', AppIcon.card),
        ),
        _Shortcuts._row(
          _tile('Empréstimos', AppIcon.loan),
          _tile('Investimentos', AppIcon.invest),
        ),
        _Shortcuts._row(
          _tile('Seguros', AppIcon.shield),
          const _HighlightShortcut('Novidades', AppIcon.gift, tag: 'NOVO'),
        ),
      ],
    ),
  );
}

/// Atalho em destaque: fundo escuro e tag. Componente "Atalho destaque".
class _HighlightShortcut extends StatelessWidget {
  const _HighlightShortcut(this.label, this.icon, {required this.tag});

  final String label;
  final GIcon icon;
  final String tag;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    child: MergeSemantics(
      child: Container(
        constraints: const BoxConstraints(minHeight: 116),
        padding: const EdgeInsets.fromLTRB(12, 16, 12, 8),
        decoration: BoxDecoration(
          color: _brand,
          borderRadius: BorderRadius.circular(_radius),
          border: Border.all(color: _brand),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 12,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8,
              children: [
                LineIcon(icon, color: _onAction, size: 32),
                Expanded(
                  child: Align(
                    heightFactor: 1,
                    alignment: Alignment.topRight,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        // Genesis Tag, status "new", tema escuro.
                        decoration: BoxDecoration(
                          color: _textSupport,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Text(
                          tag,
                          style: _text(
                            14,
                            weight: FontWeight.w600,
                            line: 20,
                            color: const Color(0xFF37FEC8),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(label, style: _strong.copyWith(color: _onAction)),
            ),
          ],
        ),
      ),
    ),
  );
}

/// Grupo de itens GArrowButton com divisores.
class _MenuList extends StatelessWidget {
  const _MenuList(this.items);

  final List<(String, GIcon)> items;

  @override
  Widget build(BuildContext context) => Container(
    clipBehavior: Clip.antiAlias,
    decoration: _cardDecoration(),
    child: Column(
      children: [
        for (final (index, (label, icon)) in items.indexed) ...[
          if (index > 0)
            const Divider(height: 1, indent: 16, endIndent: 16, color: _border),
          Semantics(
            button: true,
            child: MergeSemantics(
              child: Container(
                constraints: const BoxConstraints(minHeight: 64),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Row(
                  spacing: 12,
                  children: [
                    LineIcon(icon, color: _action),
                    Expanded(
                      child: Text(
                        label,
                        style: _text(18, weight: FontWeight.w600, line: 22),
                      ),
                    ),
                    const LineIcon(AppIcon.arrow, color: _action),
                  ],
                ),
              ),
            ),
          ),
        ],
      ],
    ),
  );
}
