import 'package:flutter/material.dart';
import 'theme.dart';

/// Fish-and-plants artwork, drawn on the 290x152 canvas of the Welcome screen.
class FishArt extends StatelessWidget {
  const FishArt({super.key, this.width = 290, this.bubbles = true});
  final double width;
  final bool bubbles;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: width,
    height: width * (bubbles ? 152 / 290 : 120 / 240),
    child: CustomPaint(painter: _FishPainter(bubbles)),
  );
}

class _FishPainter extends CustomPainter {
  _FishPainter(this.welcome);
  final bool welcome;

  void _leaf(Canvas c, Offset base, double w, double h, double lean) {
    final tip = base + Offset(lean, -h);
    final path = Path()
      ..moveTo(base.dx, base.dy)
      ..quadraticBezierTo(base.dx - w, base.dy - h * .5, tip.dx, tip.dy)
      ..quadraticBezierTo(base.dx + w, base.dy - h * .45, base.dx, base.dy);
    c.drawPath(path, Paint()..color = C.leaf);
  }

  @override
  void paint(Canvas canvas, Size size) {
    final fill = Paint()..color = C.gold;
    final line = Paint()
      ..color = C.ink
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;

    if (welcome) {
      canvas.scale(size.width / 290);
      canvas.drawOval(const Rect.fromLTWH(0, 0, 290, 152),
          Paint()..color = const Color(0xFFE3F0DF));
      _leaf(canvas, const Offset(62, 137), 22, 63, -3);
      _leaf(canvas, const Offset(72, 134), 18, 79, 8);
      _leaf(canvas, const Offset(228, 137), 18, 66, -5);
    } else {
      canvas.scale(size.width / 240);
      canvas.drawOval(const Rect.fromLTWH(0, 0, 240, 120),
          Paint()..color = C.green);
      _leaf(canvas, const Offset(46, 107), 19, 54, -3);
      _leaf(canvas, const Offset(58, 104), 16, 69, 6);
      canvas.translate(-16, -10);
    }

    // Fish, in Welcome-screen coordinates.
    final fin = Path()
      ..moveTo(162, 50)
      ..lineTo(177, 27)
      ..lineTo(189, 53)
      ..close();
    canvas.drawPath(fin, fill);
    canvas.drawPath(fin, line);
    final body = Path()
      ..moveTo(95, 80)
      ..cubicTo(115, 50, 165, 33, 214, 71)
      ..lineTo(240, 51)
      ..lineTo(240, 100)
      ..lineTo(214, 85)
      ..cubicTo(175, 118, 120, 118, 95, 80)
      ..close();
    canvas.drawPath(body, fill);
    canvas.drawPath(body, line);
    canvas.drawPath(
        Path()
          ..moveTo(127, 55)
          ..quadraticBezierTo(141, 80, 127, 103),
        line);
    canvas.drawCircle(const Offset(109, 74), 4, Paint()..color = C.ink);

    if (welcome) {
      canvas.drawCircle(const Offset(73, 38), 3, Paint()..color = C.teal);
      canvas.drawCircle(const Offset(89, 54), 5.5, line..color = C.teal);
    }
  }

  @override
  bool shouldRepaint(_FishPainter old) => old.welcome != welcome;
}

enum AppIcon { home, system, tasks, weather, records, settings }

class LineIcon extends StatelessWidget {
  const LineIcon(this.icon, {super.key, required this.color, this.size = 22});
  final AppIcon icon;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) =>
      CustomPaint(size: Size.square(size), painter: _IconPainter(icon, color));
}

class _IconPainter extends CustomPainter {
  _IconPainter(this.icon, this.color);
  final AppIcon icon;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 24);
    final p = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;
    Path poly(List<double> v, {bool close = false}) {
      final path = Path()..moveTo(v[0], v[1]);
      for (var i = 2; i < v.length; i += 2) {
        path.lineTo(v[i], v[i + 1]);
      }
      if (close) path.close();
      return path;
    }

    void rect(double l, double t, double w, double h) =>
        canvas.drawRect(Rect.fromLTWH(l, t, w, h), p);

    switch (icon) {
      case AppIcon.home:
        canvas.drawPath(
            poly([3, 10, 12, 3, 21, 10, 21, 21, 3, 21], close: true), p);
        canvas.drawPath(poly([9, 21, 9, 13, 15, 13, 15, 21]), p);
      case AppIcon.system:
        rect(3, 3, 18, 6);
        rect(5, 14, 14, 7);
        canvas.drawLine(const Offset(12, 9), const Offset(12, 14), p);
      case AppIcon.tasks:
        rect(4, 4, 16, 18);
        rect(8, 2, 8, 4);
        canvas.drawPath(poly([8, 14, 11, 17, 16, 11]), p);
      case AppIcon.weather:
        canvas.drawPath(
            Path()
              ..moveTo(7, 16)
              ..cubicTo(1, 16, 2, 8, 7.5, 9)
              ..cubicTo(9, 3, 18, 4, 17.5, 10)
              ..cubicTo(23, 10, 22, 16, 17, 16)
              ..close(),
            p);
        canvas.drawLine(const Offset(8, 19.5), const Offset(7.5, 21), p);
        canvas.drawLine(const Offset(15, 19.5), const Offset(14.5, 21), p);
      case AppIcon.records:
        rect(4, 4, 16, 18);
        canvas.drawLine(const Offset(8, 2), const Offset(8, 6), p);
        canvas.drawLine(const Offset(16, 2), const Offset(16, 6), p);
        for (final y in [10.0, 14.0, 18.0]) {
          canvas.drawLine(Offset(8, y), Offset(y == 18 ? 13 : 16, y), p);
        }
      case AppIcon.settings:
        canvas.drawPath(
            poly([9, 3, 15, 3, 16, 6, 19, 6, 22, 12, 19, 18, 16, 18, 15, 21,
              9, 21, 8, 18, 5, 18, 2, 12, 5, 6, 8, 6], close: true),
            p);
        canvas.drawCircle(const Offset(12, 12), 3.5, p);
    }
  }

  @override
  bool shouldRepaint(_IconPainter old) =>
      old.color != color || old.icon != icon;
}
