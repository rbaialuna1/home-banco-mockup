import 'package:flutter/widgets.dart';

/// Ícones exportados da Simple Design System (Figma), sem dependências externas.
/// Os caminhos usam apenas comandos SVG absolutos: M, L, H, V, C e Z.
class AppIcon {
  const AppIcon(this.size, this.stroke, this.path);

  final double size;
  final double stroke;
  final String path;

  static const bell = AppIcon(20, 2.5,
      'M11.4417 17.5C11.2952 17.7526 11.0849 17.9622 10.8319 18.1079C10.5788 18.2537 10.292 18.3304 10 18.3304C9.70802 18.3304 9.42116 18.2537 9.16814 18.1079C8.91513 17.9622 8.70484 17.7526 8.55833 17.5M15 6.66667C15 5.34058 14.4732 4.06881 13.5355 3.13113C12.5979 2.19345 11.3261 1.66667 10 1.66667C8.67392 1.66667 7.40215 2.19345 6.46447 3.13113C5.52678 4.06881 5 5.34058 5 6.66667C5 12.5 2.5 14.1667 2.5 14.1667H17.5C17.5 14.1667 15 12.5 15 6.66667Z');
  static const chat = AppIcon(20, 2.5,
      'M17.5 9.58333C17.5029 10.6832 17.2459 11.7682 16.75 12.75C16.162 13.9265 15.2581 14.916 14.1395 15.6077C13.021 16.2995 11.7319 16.6662 10.4167 16.6667C9.31678 16.6695 8.23176 16.4126 7.25 15.9167L2.5 17.5L4.08333 12.75C3.58744 11.7682 3.33047 10.6832 3.33333 9.58333C3.33384 8.26813 3.70051 6.97904 4.39227 5.86046C5.08402 4.74187 6.07355 3.83797 7.25 3.25C8.23176 2.75411 9.31678 2.49713 10.4167 2.5H10.8333C12.5703 2.59583 14.2109 3.32897 15.441 4.55905C16.671 5.78913 17.4042 7.42971 17.5 9.16667V9.58333Z');
  static const file = AppIcon(16, 2.5,
      'M13.3333 5.33334L9.33333 1.33334H4C3.64638 1.33334 3.30724 1.47382 3.05719 1.72387C2.80714 1.97392 2.66666 2.31305 2.66666 2.66668V13.3333C2.66666 13.687 2.80714 14.0261 3.05719 14.2762C3.30724 14.5262 3.64638 14.6667 4 14.6667H12C12.3536 14.6667 12.6928 14.5262 12.9428 14.2762C13.1929 14.0261 13.3333 13.687 13.3333 13.3333V5.33334ZM9.33333 1.33334V5.33334H13.3333M10.6667 8.66668H5.33333M10.6667 11.3333H5.33333M6.66666 6.00001H5.33333');
  static const zap = AppIcon(32, 3,
      'M17.3333 2.66666L4 18.6667H16L14.6667 29.3333L28 13.3333H16L17.3333 2.66666Z');
  static const bill = AppIcon(32, 3,
      'M26.6666 10.6667L18.6666 2.66668H8C7.29276 2.66668 6.61448 2.94764 6.11438 3.44774C5.61428 3.94784 5.33332 4.6261 5.33332 5.33336V26.6666C5.33332 27.374 5.61428 28.0522 6.11438 28.5524C6.61448 29.0524 7.29276 29.3334 8 29.3334H24C24.7072 29.3334 25.3856 29.0524 25.8856 28.5524C26.3858 28.0522 26.6666 27.374 26.6666 26.6666V10.6667ZM18.6666 2.66668V10.6667H26.6666M21.3334 17.3334H10.6667M21.3334 22.6666H10.6667M13.3333 12H10.6667');
  static const phone = AppIcon(32, 3,
      'M16 24H16.0133M9.33333 2.66669H22.6667C24.1394 2.66669 25.3333 3.86059 25.3333 5.33335V26.6667C25.3333 28.1394 24.1394 29.3334 22.6667 29.3334H9.33333C7.86058 29.3334 6.66667 28.1394 6.66667 26.6667V5.33335C6.66667 3.86059 7.86058 2.66669 9.33333 2.66669Z');
  static const money = AppIcon(32, 3,
      'M16 1.33331V30.6666M22.6667 6.66665H12.6667C11.429 6.66665 10.242 7.15831 9.36684 8.03348C8.49167 8.90865 8 10.0956 8 11.3333C8 12.571 8.49167 13.758 9.36684 14.6331C10.242 15.5083 11.429 16 12.6667 16H19.3333C20.571 16 21.758 16.4916 22.6332 17.3668C23.5083 18.242 24 19.429 24 20.6666C24 21.9043 23.5083 23.0913 22.6332 23.9665C21.758 24.8417 20.571 25.3333 19.3333 25.3333H8');
  static const check = AppIcon(24, 2.5, 'M20 6L9 17L4 12');
  static const drop = AppIcon(24, 2.5,
      'M12 2.68994L17.66 8.34994C18.7793 9.46855 19.5418 10.894 19.8509 12.446C20.16 13.998 20.0019 15.6068 19.3965 17.0689C18.7912 18.531 17.7658 19.7808 16.4501 20.66C15.1344 21.5393 13.5875 22.0086 12.005 22.0086C10.4225 22.0086 8.8756 21.5393 7.55989 20.66C6.24419 19.7808 5.21881 18.531 4.61346 17.0689C4.00812 15.6068 3.85 13.998 4.1591 12.446C4.46821 10.894 5.23066 9.46855 6.35 8.34994L12 2.68994Z');
  static const shield = AppIcon(24, 2.5,
      'M12 22C12 22 20 18 20 12V5L12 2L4 5V12C4 18 12 22 12 22Z');
  static const percent = AppIcon(24, 2.5,
      'M19 5L5 19M9 6.5C9 7.88071 7.88071 9 6.5 9C5.11929 9 4 7.88071 4 6.5C4 5.11929 5.11929 4 6.5 4C7.88071 4 9 5.11929 9 6.5ZM20 17.5C20 18.8807 18.8807 20 17.5 20C16.1193 20 15 18.8807 15 17.5C15 16.1193 16.1193 15 17.5 15C18.8807 15 20 16.1193 20 17.5Z');
  static const home = AppIcon(24, 2.5,
      'M9 22V12H15V22M3 9L12 2L21 9V20C21 20.5304 20.7893 21.0391 20.4142 21.4142C20.0391 21.7893 19.5304 22 19 22H5C4.46957 22 3.96086 21.7893 3.58579 21.4142C3.21071 21.0391 3 20.5304 3 20V9Z');
  static const card = AppIcon(24, 2.5,
      'M1 10H23M3 4H21C22.1046 4 23 4.89543 23 6V18C23 19.1046 22.1046 20 21 20H3C1.89543 20 1 19.1046 1 18V6C1 4.89543 1.89543 4 3 4Z');
  static const trend =
      AppIcon(24, 2.5, 'M23 6L13.5 15.5L8.5 10.5L1 18M23 12V6H17');
  static const menu = AppIcon(24, 2.5, 'M3 12H21M3 6H21M3 18H21');
}

class LineIcon extends StatelessWidget {
  const LineIcon(this.icon, {super.key, required this.color});

  final AppIcon icon;
  final Color color;

  @override
  Widget build(BuildContext context) => CustomPaint(
        size: Size.square(icon.size),
        painter: _IconPainter(icon, color),
      );
}

class _IconPainter extends CustomPainter {
  const _IconPainter(this.icon, this.color);

  final AppIcon icon;
  final Color color;

  static Path _parse(String data) {
    final path = Path();
    final tokens = RegExp(r'[MLHVCZ]|-?\d*\.?\d+')
        .allMatches(data)
        .map((m) => m[0]!)
        .toList();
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
    canvas.drawPath(
      _parse(icon.path),
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = icon.stroke
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(_IconPainter old) =>
      old.icon != icon || old.color != color;
}
