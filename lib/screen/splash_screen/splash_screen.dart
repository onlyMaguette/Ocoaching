import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/brand_mark.dart';
import 'package:patient_flutter/common/pressable.dart';
import 'package:patient_flutter/common/splash_top_bar.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/screen/splash_screen/splash_screen_controller.dart';
import 'package:patient_flutter/utils/app_theme.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/const_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SplashScreenController());
    controller.init();
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppTheme.darkOverlay,
      child: Scaffold(
        backgroundColor: ColorRes.crystalBlue,
        body: Stack(
          children: [
            const Positioned.fill(child: BrandRingsBackground()),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [const SplashTopBar(), _bottomArea(controller)],
            ),
          ],
        ),
      ),
    );
  }

  Widget _bottomArea(SplashScreenController controller) {
    return Expanded(
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: 1),
            duration: const Duration(milliseconds: 700),
            curve: Curves.easeOutCubic,
            builder: (context, t, child) => Opacity(
              opacity: t,
              child: Transform.translate(
                offset: Offset(0, 24 * (1 - t)),
                child: child,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Spacer(),
                Text(
                  ConstRes.appName.toUpperCase(),
                  style: MyTextStyle.montserratExtraBold(
                    color: ColorRes.white,
                    size: 30,
                  ).copyWith(letterSpacing: 4),
                ),
                const SizedBox(height: 12),
                Text(
                  S.current.findDoctorsBookAppointmentEtc.trim(),
                  style: MyTextStyle.montserratRegular(
                    color: ColorRes.white.withValues(alpha: 0.75),
                    size: 15,
                  ).copyWith(height: 1.5),
                ),
                const Spacer(),
                Semantics(
                  button: true,
                  child: Pressable(
                    haptic: true,
                    onTap: controller.redirectToAuthScreen,
                    child: Container(
                      height: 58,
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      decoration: BoxDecoration(
                        color: ColorRes.white,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              S.current.goToAuthentificationScrenn,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: MyTextStyle.montserratBold(
                                color: ColorRes.crystalBlue,
                                size: 15,
                              ),
                            ),
                          ),
                          Container(
                            height: 36,
                            width: 36,
                            decoration: const BoxDecoration(
                              color: ColorRes.crystalBlue,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.arrow_forward_rounded,
                              color: ColorRes.white,
                              size: 20,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
