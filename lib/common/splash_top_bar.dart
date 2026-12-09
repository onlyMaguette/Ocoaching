import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/brand_mark.dart';
import 'package:patient_flutter/common/top_bar_area.dart';
import 'package:patient_flutter/utils/asset_res.dart';
import 'package:patient_flutter/utils/color_res.dart';

/// Visuel d'en-tête plein cadre (photo + voile marine + logotype).
class SplashTopBar extends StatelessWidget {
  final bool isBackArrowVisible;

  const SplashTopBar({super.key, this.isBackArrowVisible = false});

  @override
  Widget build(BuildContext context) {
    return AuthHeroImage(
      image: AssetRes.doctor3,
      height: Get.height / 1.85,
      showBack: isBackArrowVisible,
      fadeToBrand: true,
    );
  }
}

/// Photo d'en-tête arrondie avec voile dégradé, réutilisée par les écrans
/// d'accueil et d'authentification.
class AuthHeroImage extends StatelessWidget {
  final String image;
  final double height;
  final bool showBack;
  final bool showLogo;

  /// Si vrai, la photo se fond dans un fond marine (pas d'arrondi en bas).
  final bool fadeToBrand;

  const AuthHeroImage({
    super.key,
    required this.image,
    required this.height,
    this.showBack = false,
    this.showLogo = true,
    this.fadeToBrand = false,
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
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(image, fit: BoxFit.cover),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0, 0.35, 1],
                  colors: fadeToBrand
                      ? [
                          ColorRes.crystalBlue.withValues(alpha: 0.55),
                          ColorRes.crystalBlue.withValues(alpha: 0.05),
                          ColorRes.crystalBlue,
                        ]
                      : [
                          ColorRes.crystalBlue.withValues(alpha: 0.55),
                          ColorRes.crystalBlue.withValues(alpha: 0.0),
                          ColorRes.crystalBlue.withValues(alpha: 0.35),
                        ],
                ),
              ),
            ),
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
                        background: ColorRes.white.withValues(alpha: 0.18),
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
                        child: BrandLogo(markSize: 28),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
