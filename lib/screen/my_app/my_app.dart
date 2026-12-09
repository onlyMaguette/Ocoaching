import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/screen/languages_screen/languages_screen_controller.dart';
import 'package:patient_flutter/screen/my_app/my_app_controller.dart';
import 'package:patient_flutter/screen/splash_screen/splash_screen.dart';
import 'package:patient_flutter/utils/app_theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(MyAppController());
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      locale: Locale(LanguagesScreenController.selectedLanguage),
      supportedLocales: S.delegate.supportedLocales,
      builder: (context, child) {
        // Limite le grossissement du texte système pour préserver la mise
        // en page, tout en respectant les préférences d'accessibilité.
        final media = MediaQuery.of(context);
        final scaler = media.textScaler.clamp(maxScaleFactor: 1.3);
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: AppTheme.lightOverlay,
          child: MediaQuery(
            data: media.copyWith(textScaler: scaler),
            child: ScrollConfiguration(
              behavior: MyScrollBehavior(),
              child: child!,
            ),
          ),
        );
      },
      theme: AppTheme.light,
      defaultTransition: Transition.native,
      transitionDuration: const Duration(milliseconds: 320),
      home: const SplashScreen(),
    );
  }
}

class MyScrollBehavior extends ScrollBehavior {
  @override
  ScrollPhysics getScrollPhysics(BuildContext context) =>
      const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics());

  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) {
    return child;
  }
}
