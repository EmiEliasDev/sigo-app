import 'package:cupertino_ui/cupertino_ui.dart';

import '../theme/sigo_theme.dart';

/// Lucide-style check from the handoff SVG (24×24, stroke 2, round caps).
class SigoCheckIcon extends StatelessWidget {
  const SigoCheckIcon({
    super.key,
    this.size = 24,
    this.color = SigoColors.forest,
  });

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: _CheckPainter(color),
    );
  }
}

class _CheckPainter extends CustomPainter {
  const _CheckPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2 * (size.width / 24)
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final sx = size.width / 24;
    final sy = size.height / 24;
    final path = Path()
      ..moveTo(20 * sx, 6 * sy)
      ..lineTo(9 * sx, 17 * sy)
      ..lineTo(4 * sx, 12 * sy);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_CheckPainter oldDelegate) => oldDelegate.color != color;
}
