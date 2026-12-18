import 'package:cupertino_ui/cupertino_ui.dart';

import '../theme/sigo_theme.dart';

/// Lucide-style 24×24 glyphs that stand in for SF Symbols in the design.
///
/// Path data is copied verbatim from the Figma build script
/// (`a_components.js`); `<circle>` and `<rect>` elements are expressed as
/// equivalent path data.
class SigoIconData {
  const SigoIconData(this.paths);

  final List<String> paths;
}

abstract final class SigoIcons {
  static const home = SigoIconData([
    'M15 21v-8a1 1 0 0 0-1-1h-4a1 1 0 0 0-1 1v8',
    'M3 10a2 2 0 0 1 .709-1.528l7-5.999a2 2 0 0 1 2.582 0l7 5.999A2 2 0 0 1 21 10v9a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z',
  ]);
  static const chat = SigoIconData(['M7.9 20A9 9 0 1 0 4 16.1L2 22Z']);
  static const plan = SigoIconData([
    'M9 2h6a1 1 0 0 1 1 1v2a1 1 0 0 1-1 1h-6a1 1 0 0 1-1-1v-2a1 1 0 0 1 1-1z',
    'M16 4h2a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2H6a2 2 0 0 1-2-2V6a2 2 0 0 1 2-2h2',
    'M12 11h4',
    'M12 16h4',
    'M8 11h.01',
    'M8 16h.01',
  ]);
  static const heart = SigoIconData([
    'M19 14c1.49-1.46 3-3.21 3-5.5A5.5 5.5 0 0 0 16.5 3c-1.76 0-3 .5-4.5 2-1.5-1.5-2.74-2-4.5-2A5.5 5.5 0 0 0 2 8.5c0 2.3 1.5 4.05 3 5.5l7 7Z',
  ]);
  static const user = SigoIconData([
    'M19 21v-2a4 4 0 0 0-4-4H9a4 4 0 0 0-4 4v2',
    'M8 7a4 4 0 1 0 8 0a4 4 0 1 0-8 0',
  ]);
  static const users = SigoIconData([
    'M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2',
    'M5 7a4 4 0 1 0 8 0a4 4 0 1 0-8 0',
    'M22 21v-2a4 4 0 0 0-3-3.87',
    'M16 3.13a4 4 0 0 1 0 7.75',
  ]);
  static const calendar = SigoIconData([
    'M8 2v4',
    'M16 2v4',
    'M5 4h14a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V6a2 2 0 0 1 2-2z',
    'M3 10h18',
  ]);
  static const briefcase = SigoIconData([
    'M16 20V4a2 2 0 0 0-2-2h-4a2 2 0 0 0-2 2v16',
    'M4 6h16a2 2 0 0 1 2 2v10a2 2 0 0 1-2 2H4a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2z',
  ]);
  static const grid = SigoIconData([
    'M4 3h5a1 1 0 0 1 1 1v5a1 1 0 0 1-1 1H4a1 1 0 0 1-1-1V4a1 1 0 0 1 1-1z',
    'M15 3h5a1 1 0 0 1 1 1v5a1 1 0 0 1-1 1h-5a1 1 0 0 1-1-1V4a1 1 0 0 1 1-1z',
    'M15 14h5a1 1 0 0 1 1 1v5a1 1 0 0 1-1 1h-5a1 1 0 0 1-1-1v-5a1 1 0 0 1 1-1z',
    'M4 14h5a1 1 0 0 1 1 1v5a1 1 0 0 1-1 1H4a1 1 0 0 1-1-1v-5a1 1 0 0 1 1-1z',
  ]);
  static const shield = SigoIconData([
    'M20 13c0 5-3.5 7.5-7.66 8.95a1 1 0 0 1-.67-.01C7.5 20.5 4 18 4 13V6a1 1 0 0 1 1-1c2 0 4.5-1.2 6.24-2.72a1.17 1.17 0 0 1 1.52 0C14.51 3.81 17 5 19 5a1 1 0 0 1 1 1z',
    'm9 12 2 2 4-4',
  ]);
  static const sliders = SigoIconData([
    'M21 4h-7',
    'M10 4H3',
    'M21 12h-9',
    'M8 12H3',
    'M21 20h-5',
    'M12 20H3',
    'M14 2v4',
    'M8 10v4',
    'M16 18v4',
  ]);
  static const academy = SigoIconData([
    'M21.42 10.922a1 1 0 0 0-.019-1.838L12.83 5.18a2 2 0 0 0-1.66 0L2.6 9.08a1 1 0 0 0 0 1.832l8.57 3.908a2 2 0 0 0 1.66 0z',
    'M22 10v6',
    'M6 12.5V16a6 3 0 0 0 12 0v-3.5',
  ]);
  static const bell = SigoIconData([
    'M6 8a6 6 0 0 1 12 0c0 7 3 9 3 9H3s3-2 3-9',
    'M10.3 21a1.94 1.94 0 0 0 3.4 0',
  ]);
  static const zap = SigoIconData([
    'M4 14a1 1 0 0 1-.78-1.63l9.9-10.2a.5.5 0 0 1 .86.46l-1.92 6.02A1 1 0 0 0 13 10h7a1 1 0 0 1 .78 1.63l-9.9 10.2a.5.5 0 0 1-.86-.46l1.92-6.02A1 1 0 0 0 11 14z',
  ]);
  static const check = SigoIconData(['M20 6 9 17l-5-5']);
  static const chevronRight = SigoIconData(['m9 18 6-6-6-6']);
  static const chevronLeft = SigoIconData(['m15 18-6-6 6-6']);
  static const chevronDown = SigoIconData(['m6 9 6 6 6-6']);
  static const plus = SigoIconData(['M5 12h14', 'M12 5v14']);
  static const mic = SigoIconData([
    'M12 2a3 3 0 0 0-3 3v7a3 3 0 0 0 6 0V5a3 3 0 0 0-3-3Z',
    'M19 10v2a7 7 0 0 1-14 0v-2',
    'M12 19v3',
  ]);
  static const send = SigoIconData(['m5 12 7-7 7 7', 'M12 19V5']);
  static const refresh = SigoIconData([
    'M3 12a9 9 0 0 1 9-9 9.75 9.75 0 0 1 6.74 2.74L21 8',
    'M21 3v5h-5',
    'M21 12a9 9 0 0 1-9 9 9.75 9.75 0 0 1-6.74-2.74L3 16',
    'M8 16H3v5',
  ]);
  static const utensils = SigoIconData([
    'M3 2v7c0 1.1.9 2 2 2h4a2 2 0 0 0 2-2V2',
    'M7 2v20',
    'M21 15V2a5 5 0 0 0-5 5v6c0 1.1.9 2 2 2h3Zm0 0v7',
  ]);
  static const walk = SigoIconData([
    'M11 4a2 2 0 1 0 4 0a2 2 0 1 0-4 0',
    'm9 20 3-6 3 3v4',
    'm6 12 3-4 4 1 3 3 3 1',
  ]);
  static const cart = SigoIconData([
    'M7 21a1 1 0 1 0 2 0a1 1 0 1 0-2 0',
    'M18 21a1 1 0 1 0 2 0a1 1 0 1 0-2 0',
    'M2.05 2.05h2l2.66 12.42a2 2 0 0 0 2 1.58h9.78a2 2 0 0 0 1.95-1.57l1.65-7.43H5.12',
  ]);
  static const flag = SigoIconData([
    'M4 15s1-1 4-1 5 2 8 2 4-1 4-1V3s-1 1-4 1-5-2-8-2-4 1-4 1z',
    'M4 22v-7',
  ]);
  static const camera = SigoIconData([
    'M14.5 4h-5L7 7H4a2 2 0 0 0-2 2v9a2 2 0 0 0 2 2h16a2 2 0 0 0 2-2V9a2 2 0 0 0-2-2h-3l-2.5-3z',
    'M9 13a3 3 0 1 0 6 0a3 3 0 1 0-6 0',
  ]);
  static const x = SigoIconData(['M18 6 6 18', 'm6 6 12 12']);
}

class SigoIcon extends StatelessWidget {
  const SigoIcon(
    this.icon, {
    super.key,
    this.size = 24,
    this.color = SigoColors.textPrimary,
    this.strokeWidth = 2,
    this.filled = false,
  });

  final SigoIconData icon;
  final double size;
  final Color color;
  final double strokeWidth;

  /// Fills the glyph instead of stroking it (zap badge, liked heart).
  final bool filled;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: _SigoIconPainter(icon, color, strokeWidth, filled),
    );
  }
}

class _SigoIconPainter extends CustomPainter {
  _SigoIconPainter(this.icon, this.color, this.strokeWidth, this.filled);

  final SigoIconData icon;
  final Color color;
  final double strokeWidth;
  final bool filled;

  static final Map<String, Path> _cache = {};

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24;
    final paint = Paint()
      ..color = color
      ..isAntiAlias = true;
    if (filled) {
      paint.style = PaintingStyle.fill;
    } else {
      paint
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;
    }
    canvas
      ..save()
      ..scale(scale);
    for (final data in icon.paths) {
      final path = _cache.putIfAbsent(data, () => _SvgPathParser(data).parse());
      canvas.drawPath(path, paint);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_SigoIconPainter old) =>
      old.icon != icon ||
      old.color != color ||
      old.strokeWidth != strokeWidth ||
      old.filled != filled;
}

/// Minimal SVG path-data parser covering the commands Lucide uses
/// (M L H V C S A Z, absolute and relative).
class _SvgPathParser {
  _SvgPathParser(this.source);

  final String source;
  int _i = 0;

  bool get _done => _i >= source.length;

  void _skipSeparators() {
    while (!_done) {
      final c = source[_i];
      if (c == ' ' || c == ',' || c == '\n' || c == '\t') {
        _i++;
      } else {
        break;
      }
    }
  }

  bool _nextIsNumber() {
    _skipSeparators();
    if (_done) return false;
    final c = source.codeUnitAt(_i);
    return (c >= 48 && c <= 57) || c == 45 || c == 43 || c == 46;
  }

  double _number() {
    _skipSeparators();
    final start = _i;
    if (source[_i] == '-' || source[_i] == '+') _i++;
    var seenDot = false;
    var seenExp = false;
    while (!_done) {
      final c = source[_i];
      if (c.codeUnitAt(0) >= 48 && c.codeUnitAt(0) <= 57) {
        _i++;
      } else if (c == '.' && !seenDot && !seenExp) {
        seenDot = true;
        _i++;
      } else if ((c == 'e' || c == 'E') && !seenExp) {
        seenExp = true;
        _i++;
        if (!_done && (source[_i] == '-' || source[_i] == '+')) _i++;
      } else {
        break;
      }
    }
    return double.parse(source.substring(start, _i));
  }

  bool _flag() {
    _skipSeparators();
    final value = source[_i] == '1';
    _i++;
    return value;
  }

  Path parse() {
    final path = Path();
    var current = Offset.zero;
    var start = Offset.zero;
    Offset? lastControl;
    String? command;

    while (true) {
      _skipSeparators();
      if (_done) break;
      final c = source[_i];
      if (RegExp('[A-Za-z]').hasMatch(c)) {
        command = c;
        _i++;
      } else if (command == null) {
        break;
      }
      final cmd = command;
      final relative = cmd == cmd.toLowerCase();
      final base = relative ? current : Offset.zero;

      switch (cmd.toUpperCase()) {
        case 'M':
          current = base + Offset(_number(), _number());
          start = current;
          path.moveTo(current.dx, current.dy);
          command = relative ? 'l' : 'L';
          lastControl = null;
        case 'L':
          current = base + Offset(_number(), _number());
          path.lineTo(current.dx, current.dy);
          lastControl = null;
        case 'H':
          final x = _number();
          current = Offset(relative ? current.dx + x : x, current.dy);
          path.lineTo(current.dx, current.dy);
          lastControl = null;
        case 'V':
          final y = _number();
          current = Offset(current.dx, relative ? current.dy + y : y);
          path.lineTo(current.dx, current.dy);
          lastControl = null;
        case 'C':
          final c1 = base + Offset(_number(), _number());
          final c2 = base + Offset(_number(), _number());
          final end = base + Offset(_number(), _number());
          path.cubicTo(c1.dx, c1.dy, c2.dx, c2.dy, end.dx, end.dy);
          lastControl = c2;
          current = end;
        case 'S':
          final c1 = lastControl == null ? current : current * 2 - lastControl;
          final c2 = base + Offset(_number(), _number());
          final end = base + Offset(_number(), _number());
          path.cubicTo(c1.dx, c1.dy, c2.dx, c2.dy, end.dx, end.dy);
          lastControl = c2;
          current = end;
        case 'A':
          final rx = _number();
          final ry = _number();
          final rotation = _number();
          final largeArc = _flag();
          final sweep = _flag();
          final end = base + Offset(_number(), _number());
          path.arcToPoint(
            end,
            radius: Radius.elliptical(rx, ry),
            rotation: rotation,
            largeArc: largeArc,
            clockwise: sweep,
          );
          current = end;
          lastControl = null;
        case 'Z':
          path.close();
          current = start;
          lastControl = null;
          command = null;
          continue;
        default:
          return path;
      }
      if (!_nextIsNumber() && !_done) {
        command = null;
      }
    }
    return path;
  }
}
