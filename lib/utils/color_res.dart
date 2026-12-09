import 'dart:ui';

/// Palette Ocoaching, dérivée du logo (anneau blanc sur bleu marine #15203C).
///
/// Les noms historiques sont conservés pour que tout l'existant bascule
/// automatiquement sur la nouvelle identité. Les nouveaux écrans utilisent de
/// préférence les alias sémantiques en bas de fichier.
class ColorRes {
  static const Color transparent = Color(0x00000000);

  // ── Marque ────────────────────────────────────────────────────────────────
  /// Bleu marine du logo : couleur principale (boutons, en-têtes, sélection).
  static const Color crystalBlue = Color(0xff15203C);

  /// Accent interactif (liens, états actifs, chargements).
  static const Color darkSkyBlue = Color(0xff4C6FFF);
  static const Color havelockBlue = Color(0xff4C6FFF);
  static const Color tuftsBlue = Color(0xff3F5FE0);

  /// Bleu nuit plus clair, utilisé en fin de dégradé.
  static const Color tuftsBlue100 = Color(0xff2E3F72);

  // ── Neutres ───────────────────────────────────────────────────────────────
  static const Color white = Color(0xffFFFFFF);
  static const Color black = Color(0xff0E1528);
  static const Color darkJungleGreen = Color(0xff161E33);
  static const Color iceberg = Color(0xffE9EDFF);

  // ── Statuts ───────────────────────────────────────────────────────────────
  static const Color bittersweet = Color(0xffF0635B);
  static const Color lightRed = Color(0xffEB5450);
  static const Color ferrariRed = Color(0xffDC3B36);
  static const Color darkGreen = Color(0xff0E8A5F);
  static const Color irishGreen = Color(0xff12996A);
  static const Color mediumGreen = Color(0xff1DB97A);
  static const Color fadedOrange = Color(0xffF2A24B);
  static const Color pastelOrange = Color(0xffF5A85A);
  static const Color mangoOrange = Color(0xffF08C2E);
  static const Color pinkLace = Color(0xffFDE7E6);

  // ── Surfaces ──────────────────────────────────────────────────────────────
  static const Color snowDrift = Color(0xffF8F9FC);
  static const Color whiteSmoke = Color(0xffF2F4F9);
  static const Color aquaHaze = Color(0xffEEF1F7);
  static const Color dawnPink = Color(0xffE7EAF2);
  static const Color softPeach = Color(0xffECEFF5);
  static const Color lightGrey = Color(0xffD9DDE8);
  static const Color silver = Color(0xffC4C9D6);
  static const Color greyShade300 = Color(0xffE3E6EE);
  static const Color mercury = Color(0xffE6E9F0);
  static const Color blueLagoon = Color(0x77E6E8EF);

  // ── Textes ────────────────────────────────────────────────────────────────
  static const Color nobel = Color(0xffAEB4C4);
  static const Color silverChalice = Color(0xffA3A9BA);
  static const Color charcoalGrey = Color(0xff1B2440);
  static const Color davyGrey = Color(0xff4A5372);
  static const Color smokeyGrey = Color(0xff656E8A);
  static const Color battleshipGrey = Color(0xff7E869E);
  static const Color grey = Color(0xff8A91A8);

  // ── Alias sémantiques ─────────────────────────────────────────────────────
  static const Color brand = crystalBlue;
  static const Color brandSoft = tuftsBlue100;
  static const Color accent = havelockBlue;
  static const Color background = snowDrift;
  static const Color surface = white;
  static const Color surfaceMuted = whiteSmoke;
  static const Color border = mercury;
  static const Color textPrimary = charcoalGrey;
  static const Color textSecondary = davyGrey;
  static const Color textMuted = grey;
  static const Color star = Color(0xffF5B83D);
}
