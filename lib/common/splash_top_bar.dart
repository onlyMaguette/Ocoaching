import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/brand_mark.dart';
import 'package:patient_flutter/common/top_bar_area.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

/// En-tête du splash : illustration de marque en plein cadre.
class SplashTopBar extends StatelessWidget {
  final bool isBackArrowVisible;

  const SplashTopBar({super.key, this.isBackArrowVisible = false});

  @override
  Widget build(BuildContext context) {
    return AuthHeroImage(
      height: Get.height / 1.85,
      showBack: isBackArrowVisible,
      showLogo: false,
      fadeToBrand: true,
    );
  }
}

/// En-tête illustré des écrans d'accueil et d'authentification.
///
/// Illustration vectorielle aux couleurs du logo (anneaux, monogramme et
/// pastilles flottantes évoquant le coaching, l'agenda et l'échange), à la
/// place de photos : nette à toutes les tailles, légère et cohérente.
class AuthHeroImage extends StatelessWidget {
  final double height;
  final bool showBack;
  final bool showLogo;

  /// Si vrai, l'en-tête se fond dans un fond marine (pas d'arrondi en bas).
  final bool fadeToBrand;

  /// Version réduite (moins de pastilles), pour les petits en-têtes.
  final bool compact;

  const AuthHeroImage({
    super.key,
    required this.height,
    this.showBack = false,
    this.showLogo = true,
    this.fadeToBrand = false,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final radius = fadeToBrand
        ? BorderRadius.zero
        : const BorderRadius.vertical(bottom: Radius.circular(32));
    return SizedBox(
      height: height,
      width: double.infinity,
      child: ClipRRect(
        borderRadius: radius,
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: fadeToBrand
                ? const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [ColorRes.tuftsBlue100, ColorRes.crystalBlue],
                  )
                : MyTextStyle.linearTopGradient,
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              BrandIllustration(compact: compact),
              SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (showBack) ...[
                        TopBarIconButton(
                          icon: Icons.arrow_back_ios_new_rounded,
                          iconSize: 17,
                          color: ColorRes.white,
                          background: ColorRes.white.withValues(alpha: 0.14),
                          onTap: () => Get.back(),
                          semanticLabel: MaterialLocalizations.of(
                            context,
                          ).backButtonTooltip,
                        ),
                        const SizedBox(width: 12),
                      ],
                      if (showLogo)
                        const Padding(
                          padding: EdgeInsets.only(top: 8),
                          child: BrandLogo(markSize: 26),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Composition vectorielle animée : halo, anneaux concentriques, monogramme
/// central et pastilles qui flottent doucement autour.
class BrandIllustration extends StatefulWidget {
  final bool compact;

  const BrandIllustration({super.key, this.compact = false});

  @override
  State<BrandIllustration> createState() => _BrandIllustrationState();
}

class _BrandIllustrationState extends State<BrandIllustration>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 6),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Respecte le réglage « réduire les animations » du téléphone.
    if (MediaQuery.of(context).disableAnimations) {
      _c.stop();
    } else if (!_c.isAnimating) {
      _c.repeat();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, box) {
        final w = box.maxWidth;
        final h = box.maxHeight;
        // Centre de la composition, un peu sous le haut pour laisser la place
        // à la barre d'état et au logo.
        final cx = w / 2;
        final cy = h * (widget.compact ? 0.62 : 0.56);
        final unit = math.min(w, h * 1.1);
        final markSize = unit * (widget.compact ? 0.24 : 0.28);

        final chips = widget.compact
            ? <_ChipSpec>[
                _ChipSpec(Icons.self_improvement_rounded, -0.40, 0.10, 0.0),
                _ChipSpec(Icons.event_available_rounded, 0.40, -0.02, 0.3),
                _ChipSpec(Icons.forum_rounded, 0.24, 0.30, 0.6, small: true),
              ]
            : <_ChipSpec>[
                _ChipSpec(Icons.self_improvement_rounded, -0.36, -0.30, 0.0),
                _ChipSpec(Icons.event_available_rounded, 0.34, -0.18, 0.25),
                _ChipSpec(Icons.forum_rounded, -0.30, 0.26, 0.5),
                _ChipSpec(Icons.videocam_rounded, 0.30, 0.30, 0.75),
                _ChipSpec(Icons.star_rounded, 0.05, -0.43, 0.4, small: true),
                _ChipSpec(
                  Icons.favorite_rounded,
                  -0.42,
                  0.02,
                  0.9,
                  small: true,
                ),
              ];

        return AnimatedBuilder(
          animation: _c,
          builder: (context, _) {
            final t = _c.value * 2 * math.pi;
            return Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned.fill(
                  child: CustomPaint(
                    painter: _HeroRingsPainter(
                      center: Offset(cx, cy),
                      base: unit * 0.22,
                      phase: _c.value,
                    ),
                  ),
                ),
                // Monogramme central dans un disque lumineux.
                Positioned(
                  left: cx - markSize,
                  top: cy - markSize,
                  child: Container(
                    width: markSize * 2,
                    height: markSize * 2,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          ColorRes.havelockBlue.withValues(alpha: 0.35),
                          ColorRes.havelockBlue.withValues(alpha: 0.0),
                        ],
                      ),
                    ),
                    child: Container(
                      width: markSize * 1.25,
                      height: markSize * 1.25,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: ColorRes.white.withValues(alpha: 0.08),
                        border: Border.all(
                          color: ColorRes.white.withValues(alpha: 0.18),
                        ),
                      ),
                      child: BrandMark(size: markSize * 0.8),
                    ),
                  ),
                ),
                for (final c in chips)
                  _floatingChip(
                    c,
                    Offset(
                      cx + c.dx * unit,
                      cy +
                          c.dy * unit +
                          math.sin(t + c.phase * 2 * math.pi) * 6,
                    ),
                    unit,
                  ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _floatingChip(_ChipSpec c, Offset center, double unit) {
    final size = unit * (c.small ? 0.10 : 0.15);
    return Positioned(
      left: center.dx - size / 2,
      top: center.dy - size / 2,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: c.small
              ? ColorRes.white.withValues(alpha: 0.14)
              : ColorRes.white,
          borderRadius: BorderRadius.circular(size * 0.32),
          border: c.small
              ? Border.all(color: ColorRes.white.withValues(alpha: 0.25))
              : null,
          boxShadow: c.small
              ? null
              : [
                  BoxShadow(
                    color: ColorRes.black.withValues(alpha: 0.25),
                    blurRadius: 24,
                    offset: const Offset(0, 10),
                  ),
                ],
        ),
        child: Icon(
          c.icon,
          size: size * 0.5,
          color: c.small ? ColorRes.white : ColorRes.crystalBlue,
        ),
      ),
    );
  }
}

class _ChipSpec {
  final IconData icon;
  final double dx;
  final double dy;
  final double phase;
  final bool small;

  _ChipSpec(this.icon, this.dx, this.dy, this.phase, {this.small = false});
}

class _HeroRingsPainter extends CustomPainter {
  final Offset center;
  final double base;
  final double phase;

  _HeroRingsPainter({
    required this.center,
    required this.base,
    required this.phase,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..style = PaintingStyle.stroke;
    for (var i = 1; i <= 4; i++) {
      p
        ..strokeWidth = 1.2
        ..color = ColorRes.white.withValues(alpha: 0.12 - i * 0.02);
      canvas.drawCircle(center, base * (0.9 + i * 0.55), p);
    }
    // Petit point qui parcourt l'orbite principale, rappel du point du logo.
    final r = base * 1.45;
    final a = phase * 2 * math.pi - math.pi / 4;
    canvas.drawCircle(
      center + Offset(math.cos(a), math.sin(a)) * r,
      3.5,
      Paint()..color = ColorRes.white.withValues(alpha: 0.6),
    );
  }

  @override
  bool shouldRepaint(covariant _HeroRingsPainter old) =>
      old.phase != phase || old.center != center || old.base != base;
}
