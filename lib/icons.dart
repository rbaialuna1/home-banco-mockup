import 'package:flutter/widgets.dart';

part 'icons_data.dart';

/// Ícone da biblioteca Genesis Ícones, desenhado sem dependências externas.
/// Os caminhos usam apenas comandos SVG absolutos: M, L, H, V, C e Z.
class GIcon {
  const GIcon(this.box, this.paths);

  final double box;
  final List<GPath> paths;
}

class GPath {
  const GPath(
    this.data, {
    this.evenOdd = false,
    this.stroke = 0,
    this.knockout = false,
  });

  final String data;
  final bool evenOdd;
  final double stroke;

  /// Traço branco sobre o desenho (o "check" do ícone de sucesso).
  final bool knockout;
}

/// Seta do componente GArrowButton.
const _arrow = GIcon(24, [
  GPath(
    'M19.893 11.493C19.83 11.33 19.735 11.18 19.613 11.053L12.947 4.387C12.696 4.136 12.355 3.995 12 3.995C11.645 3.995 11.304 4.136 11.053 4.387C10.802 4.638 10.661 4.978 10.661 5.333C10.661 5.688 10.802 6.029 11.053 6.28L15.453 10.667H5.333C4.98 10.667 4.641 10.807 4.391 11.057C4.14 11.307 4 11.646 4 12C4 12.354 4.14 12.693 4.391 12.943C4.641 13.193 4.98 13.333 5.333 13.333H15.453L11.053 17.72C10.802 17.973 10.659 18.31 10.659 18.667C10.659 19.023 10.802 19.361 11.053 19.613C11.304 19.864 11.645 20.008 12 20.008C12.355 20.008 12.696 19.864 12.947 19.613L19.613 12.947C19.735 12.82 19.83 12.67 19.893 12.507C20.027 12.182 20.027 11.818 19.893 11.493Z',
    evenOdd: true,
  ),
]);

class AppIcon {
  static const bell = _notificacao;
  static const chat = _chat;
  static const statement = _extrato;
  static const pix = _pix;
  static const bill = _pagamentoDeTitulos;
  static const phone = _recargaCelular;
  static const loan = _emprestimo;
  static const check = _success;
  static const gas = _foguinhoPreenchido;
  static const shield = _seguros;
  static const pharmacy = _remedio;
  static const home = _casa;
  static const card = _cartao;
  static const invest = _investimento;
  static const menu = _menu;
  static const close = _close;
  static const user = _perfil;
  static const gift = _planoDeBeneficios;
  static const receipt = _recibo;
  static const calendar = _calendario;
  static const repeat = _debitoAutomatico;
  static const lock = _cadeado;
  static const sliders = _ajustes;
  static const virtualCard = _cartaoVirtual;
  static const plus = _adicionar;
  static const help = _saibaMais;
  static const pin = _localizacao;
  static const logout = _logout;
  static const arrow = _arrow;
}

class LineIcon extends StatelessWidget {
  const LineIcon(this.icon, {super.key, required this.color, this.size = 24});

  final GIcon icon;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) =>
      CustomPaint(size: Size.square(size), painter: _IconPainter(icon, color));
}

class _IconPainter extends CustomPainter {
  const _IconPainter(this.icon, this.color);

  final GIcon icon;
  final Color color;

  static Path _parse(String data) {
    final path = Path();
    final tokens = RegExp(
      r'[MLHVCZ]|-?\d*\.?\d+(?:e-?\d+)?',
    ).allMatches(data).map((m) => m[0]!).toList();
    var i = 0;
    var command = 'M';
    var x = 0.0, y = 0.0;
    double next() => double.parse(tokens[i++]);
    while (i < tokens.length) {
      if ('MLHVCZ'.contains(tokens[i])) command = tokens[i++];
      switch (command) {
        case 'M':
          x = next();
          y = next();
          path.moveTo(x, y);
          command = 'L';
        case 'L':
          x = next();
          y = next();
          path.lineTo(x, y);
        case 'H':
          x = next();
          path.lineTo(x, y);
        case 'V':
          y = next();
          path.lineTo(x, y);
        case 'C':
          final x1 = next(), y1 = next(), x2 = next(), y2 = next();
          x = next();
          y = next();
          path.cubicTo(x1, y1, x2, y2, x, y);
        case 'Z':
          path.close();
      }
    }
    return path;
  }

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / icon.box);
    for (final part in icon.paths) {
      final path = _parse(part.data);
      if (part.evenOdd) path.fillType = PathFillType.evenOdd;
      final paint = Paint()
        ..color = part.knockout ? const Color(0xFFFFFFFF) : color;
      if (part.stroke > 0) {
        paint
          ..style = PaintingStyle.stroke
          ..strokeWidth = part.stroke
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round;
      }
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(_IconPainter old) =>
      old.icon != icon || old.color != color;
}
