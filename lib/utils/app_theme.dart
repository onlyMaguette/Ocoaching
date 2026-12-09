import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/font_res.dart';

/// Jetons de design partagés (rayons, ombres, espacements, durées).
class AppDecor {
  /// Bordure de champ de saisie arrondie.
  static OutlineInputBorder inputBorder(Color c, [double w = 1]) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusM),
        borderSide: BorderSide(color: c, width: w),
      );

  static const double radiusS = 10;
  static const double radiusM = 14;
  static const double radiusL = 20;
  static const double radiusXL = 28;

  static const double gutter = 20;

  static const Duration fast = Duration(milliseconds: 180);
  static const Duration medium = Duration(milliseconds: 280);

  /// Ombre douce et diffuse, teintée du bleu de la marque.
  static List<BoxShadow> softShadow = [
    BoxShadow(
      color: ColorRes.crystalBlue.withValues(alpha: 0.06),
      blurRadius: 24,
      offset: const Offset(0, 8),
    ),
    BoxShadow(
      color: ColorRes.crystalBlue.withValues(alpha: 0.03),
      blurRadius: 4,
      offset: const Offset(0, 1),
    ),
  ];

  static List<BoxShadow> strongShadow = [
    BoxShadow(
      color: ColorRes.crystalBlue.withValues(alpha: 0.22),
      blurRadius: 24,
      offset: const Offset(0, 10),
    ),
  ];

  /// Carte blanche standard de l'application.
  static BoxDecoration card({double radius = radiusL, Color? color}) =>
      BoxDecoration(
        color: color ?? ColorRes.white,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: ColorRes.mercury.withValues(alpha: 0.7)),
        boxShadow: softShadow,
      );
}

class AppTheme {
  static const SystemUiOverlayStyle lightOverlay = SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
    statusBarBrightness: Brightness.light,
    systemNavigationBarColor: ColorRes.white,
    systemNavigationBarIconBrightness: Brightness.dark,
  );

  /// Pour les écrans à fond sombre (splash, en-têtes photo).
  static const SystemUiOverlayStyle darkOverlay = SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    statusBarBrightness: Brightness.dark,
    systemNavigationBarColor: ColorRes.crystalBlue,
    systemNavigationBarIconBrightness: Brightness.light,
  );

  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(
      seedColor: ColorRes.crystalBlue,
      primary: ColorRes.crystalBlue,
      onPrimary: ColorRes.white,
      secondary: ColorRes.havelockBlue,
      onSecondary: ColorRes.white,
      surface: ColorRes.white,
      onSurface: ColorRes.charcoalGrey,
      error: ColorRes.lightRed,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      fontFamily: FontRes.regular,
      scaffoldBackgroundColor: ColorRes.snowDrift,
      canvasColor: ColorRes.white,
      splashFactory: InkSparkle.splashFactory,
      splashColor: ColorRes.crystalBlue.withValues(alpha: 0.04),
      highlightColor: Colors.transparent,
      dividerColor: ColorRes.mercury,
      dividerTheme: const DividerThemeData(
        color: ColorRes.mercury,
        thickness: 1,
        space: 1,
      ),
      visualDensity: VisualDensity.standard,
      materialTapTargetSize: MaterialTapTargetSize.padded,
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeForwardsPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: ColorRes.white,
        surfaceTintColor: Colors.transparent,
        foregroundColor: ColorRes.charcoalGrey,
        elevation: 0,
        centerTitle: true,
        systemOverlayStyle: lightOverlay,
        titleTextStyle: TextStyle(
          fontFamily: FontRes.bold,
          fontSize: 17,
          color: ColorRes.charcoalGrey,
        ),
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: ColorRes.crystalBlue,
        selectionColor: ColorRes.havelockBlue.withValues(alpha: 0.25),
        selectionHandleColor: ColorRes.havelockBlue,
      ),
      // Volontairement minimal : de nombreux champs existants sont imbriqués
      // dans leurs propres conteneurs décorés.
      inputDecorationTheme: const InputDecorationTheme(
        hintStyle: TextStyle(
          fontFamily: FontRes.medium,
          color: ColorRes.silverChalice,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: ColorRes.crystalBlue,
          foregroundColor: ColorRes.white,
          elevation: 0,
          minimumSize: const Size(64, 54),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDecor.radiusM),
          ),
          textStyle: const TextStyle(
            fontFamily: FontRes.semiBold,
            fontSize: 15,
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: ColorRes.crystalBlue,
          minimumSize: const Size(64, 54),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDecor.radiusM),
          ),
          textStyle: const TextStyle(
            fontFamily: FontRes.semiBold,
            fontSize: 15,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: ColorRes.crystalBlue,
          minimumSize: const Size(64, 54),
          side: const BorderSide(color: ColorRes.lightGrey),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDecor.radiusM),
          ),
          textStyle: const TextStyle(
            fontFamily: FontRes.semiBold,
            fontSize: 15,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: ColorRes.crystalBlue,
          textStyle: const TextStyle(fontFamily: FontRes.semiBold),
        ),
      ),
      cardTheme: CardThemeData(
        color: ColorRes.white,
        surfaceTintColor: Colors.transparent,
        shadowColor: ColorRes.crystalBlue.withValues(alpha: 0.18),
      ),
      checkboxTheme: CheckboxThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        side: const BorderSide(color: ColorRes.silver, width: 1.5),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: ColorRes.havelockBlue,
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: ColorRes.white,
        surfaceTintColor: Colors.transparent,
        showDragHandle: false,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: ColorRes.white,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDecor.radiusXL),
        ),
        titleTextStyle: const TextStyle(
          fontFamily: FontRes.bold,
          fontSize: 18,
          color: ColorRes.charcoalGrey,
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: ColorRes.crystalBlue,
        contentTextStyle: const TextStyle(
          fontFamily: FontRes.medium,
          color: ColorRes.white,
          fontSize: 14,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDecor.radiusM),
        ),
      ),
      tabBarTheme: const TabBarThemeData(
        labelColor: ColorRes.crystalBlue,
        unselectedLabelColor: ColorRes.grey,
        indicatorColor: ColorRes.crystalBlue,
        dividerColor: Colors.transparent,
        labelStyle: TextStyle(fontFamily: FontRes.semiBold, fontSize: 14),
        unselectedLabelStyle: TextStyle(
          fontFamily: FontRes.medium,
          fontSize: 14,
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: ColorRes.whiteSmoke,
        selectedColor: ColorRes.crystalBlue,
        side: BorderSide.none,
        labelStyle: const TextStyle(
          fontFamily: FontRes.medium,
          color: ColorRes.charcoalGrey,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(40)),
      ),
      datePickerTheme: DatePickerThemeData(
        backgroundColor: ColorRes.white,
        surfaceTintColor: Colors.transparent,
        headerBackgroundColor: ColorRes.crystalBlue,
        headerForegroundColor: ColorRes.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDecor.radiusXL),
        ),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: ColorRes.white,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDecor.radiusM),
        ),
        textStyle: const TextStyle(
          fontFamily: FontRes.medium,
          color: ColorRes.charcoalGrey,
        ),
      ),
      iconTheme: const IconThemeData(color: ColorRes.charcoalGrey),
    );
  }
}
