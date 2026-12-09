import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/const_res.dart';
import 'package:patient_flutter/utils/font_res.dart';

/// Monogramme Ocoaching : l'anneau ouvert et son point, redessiné en vectoriel
/// d'après le logo pour être net à toutes les tailles.
class BrandMark extends StatelessWidget {
  final double size;
  final Color color;

  const BrandMark({super.key, this.size = 48, this.color = ColorRes.white});

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: CustomPaint(painter: _BrandMarkPainter(color)),
    );
  }
}

class _BrandMarkPainter extends CustomPainter {
  final Color color;

  _BrandMarkPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    // Proportions relevées sur le logo : anneau épais, interrompu en haut à
    // droite par un point plein légèrement détaché.
    final s = size.width;
    final stroke = s * 0.13;
    final center = Offset(s * 0.47, s * 0.53);
    final radius = s * 0.36;
    const dotAngle = -0.29 * math.pi; // haut-droite
    const gap = 0.80; // ouverture totale de l'anneau, en radians
    final ring = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.butt;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      dotAngle + gap / 2,
      2 * math.pi - gap,
      false,
      ring,
    );
    final dotCenter =
        center +
        Offset(math.cos(dotAngle), math.sin(dotAngle)) * (radius + s * 0.01);
    canvas.drawCircle(dotCenter, s * 0.09, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant _BrandMarkPainter oldDelegate) =>
      oldDelegate.color != color;
}

/// Logotype complet : monogramme + nom espacé, comme sur le logo.
class BrandLogo extends StatelessWidget {
  final double markSize;
  final Color color;
  final bool showWordmark;

  const BrandLogo({
    super.key,
    this.markSize = 40,
    this.color = ColorRes.white,
    this.showWordmark = true,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        BrandMark(size: markSize, color: color),
        if (showWordmark) ...[
          SizedBox(width: markSize * 0.3),
          Text(
            ConstRes.appName.toUpperCase(),
            style: TextStyle(
              fontFamily: FontRes.semiBold,
              fontSize: markSize * 0.42,
              letterSpacing: markSize * 0.12,
              color: color,
            ),
          ),
        ],
      ],
    );
  }
}

/// Décor de fond reprenant l'anneau du logo, en filigrane.
class BrandRingsBackground extends StatelessWidget {
  final Color color;

  const BrandRingsBackground({super.key, this.color = ColorRes.white});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: CustomPaint(size: Size.infinite, painter: _RingsPainter(color)),
    );
  }
}

class _RingsPainter extends CustomPainter {
  final Color color;

  _RingsPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..style = PaintingStyle.stroke
      ..color = color.withValues(alpha: 0.06);
    final c = Offset(size.width * 0.95, size.height * 0.05);
    for (var i = 1; i <= 4; i++) {
      p.strokeWidth = 26.0 / i;
      canvas.drawCircle(c, size.shortestSide * 0.32 * i, p);
    }
    canvas.drawCircle(
      Offset(size.width * 0.12, size.height * 0.92),
      size.shortestSide * 0.22,
      p..strokeWidth = 14,
    );
  }

  @override
  bool shouldRepaint(covariant _RingsPainter oldDelegate) =>
      oldDelegate.color != color;
}
