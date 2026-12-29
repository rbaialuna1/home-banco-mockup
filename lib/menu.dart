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
            borderRadius: BorderRadius.circular(16),
            child: child,
          ),
        );
}

/// Menu lateral. Somente o botão "Fechar" tem ação.
class _MenuDrawer extends StatelessWidget {
  const _MenuDrawer();

  static const _groups = <String, List<(String, AppIcon)>>{
    'Minha conta': [
      ('Ver extrato', AppIcon.statement),
      ('Dados da conta', AppIcon.user),
      ('Comprovantes', AppIcon.download),
      ('Informe de rendimentos', AppIcon.calendar),
    ],
    'Pagamentos': [
      ('Pagar boleto', AppIcon.statement),
      ('Débito automático', AppIcon.repeat),
      ('Recarga de celular', AppIcon.smartphone),
    ],
    'Área Pix': [
      ('Fazer um Pix', AppIcon.send),
      ('Receber com Pix', AppIcon.download),
      ('Minhas chaves Pix', AppIcon.key),
      ('Limites do Pix', AppIcon.sliders),
    ],
    'Meus cartões': [
      ('Ver fatura', AppIcon.statement),
      ('Cartão virtual', AppIcon.smartphone),
      ('Bloquear cartão', AppIcon.lock),
    ],
    'Meus empréstimos': [
      ('Meus contratos', AppIcon.statement),
      ('Simular empréstimo', AppIcon.dollar),
      ('Antecipar parcelas', AppIcon.calendar),
    ],
    'Meus investimentos': [
      ('Valor investido', AppIcon.trend),
      ('Começar a investir', AppIcon.plus),
    ],
    'Meus seguros': [
      ('Seguros contratados', AppIcon.shield),
      ('Contratar um seguro', AppIcon.plus),
    ],
    'Segurança': [
      ('Trocar senha', AppIcon.lock),
      ('Aparelhos com acesso', AppIcon.smartphone),
      ('Avisar perda ou roubo', AppIcon.alert),
    ],
    'Ajuda': [
      ('Falar com atendente', AppIcon.attendant),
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
                child: Text('Menu', style: _heading),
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
                          decoration: BoxDecoration(
                            color: _page,
                            shape: BoxShape.circle,
                            border: Border.all(color: _border),
                          ),
                          child: const LineIcon(AppIcon.close, color: _ink),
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

  static Widget _tile(String label, AppIcon icon) =>
      _Shortcut(label, icon, singleLine: true);

  @override
  Widget build(BuildContext context) => _Titled(
    'Produtos',
    Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 12,
      children: [
        _Shortcuts._row(
          _tile('Conta', AppIcon.userLarge),
          _tile('Cartões', AppIcon.cardLarge),
        ),
        _Shortcuts._row(
          _tile('Empréstimos', AppIcon.money),
          _tile('Investimentos', AppIcon.trendLarge),
        ),
        _Shortcuts._row(
          _tile('Seguros', AppIcon.shieldLarge),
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
  final AppIcon icon;
  final String tag;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    child: MergeSemantics(
      child: Container(
        constraints: const BoxConstraints(minHeight: 116),
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
        decoration: BoxDecoration(
          color: _brand,
          borderRadius: BorderRadius.circular(16),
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
                LineIcon(icon, color: _onBrand),
                Expanded(
                  child: Align(
                    heightFactor: 1,
                    alignment: Alignment.topRight,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: _page,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(tag, style: _text(16, height: 1)),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(label, style: _strong.copyWith(color: _onBrand)),
            ),
          ],
        ),
      ),
    ),
  );
}

class _MenuList extends StatelessWidget {
  const _MenuList(this.items);

  final List<(String, AppIcon)> items;

  @override
  Widget build(BuildContext context) => Container(
    clipBehavior: Clip.antiAlias,
    decoration: BoxDecoration(
      color: _border,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: _border),
    ),
    child: Column(
      spacing: 1,
      children: [
        for (final (label, icon) in items)
          Semantics(
            button: true,
            child: MergeSemantics(
              child: Container(
                color: _surface,
                constraints: const BoxConstraints(minHeight: 56),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Row(
                  spacing: 12,
                  children: [
                    LineIcon(icon, color: _ink),
                    Expanded(child: Text(label, style: _body)),
                    const LineIcon(AppIcon.chevron, color: _ink),
                  ],
                ),
              ),
            ),
          ),
      ],
    ),
  );
}
