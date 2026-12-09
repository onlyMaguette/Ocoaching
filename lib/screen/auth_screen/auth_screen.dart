import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/splash_top_bar.dart';
import 'package:patient_flutter/common/text_button_custom.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/screen/login_screen/login_screen.dart';
import 'package:patient_flutter/screen/registration_screen/registration_screen.dart';
import 'package:patient_flutter/utils/app_theme.dart';
import 'package:patient_flutter/utils/asset_res.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppTheme.darkOverlay.copyWith(
        systemNavigationBarColor: ColorRes.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: ColorRes.white,
        body: Column(
          children: [
            AuthHeroImage(image: AssetRes.doctor4, height: Get.height / 2.05),
            Expanded(
              child: SafeArea(
                top: false,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return SingleChildScrollView(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: constraints.maxHeight,
                        ),
                        child: IntrinsicHeight(
                          child: Column(
                            children: [
                              const SizedBox(height: 28),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      S
                                          .of(context)
                                          .appointmentOnlineDiagnosticBookingManagementMultivendorApp
                                          .trim(),
                                      style: MyTextStyle.montserratExtraBold(
                                        color: ColorRes.charcoalGrey,
                                        size: 22,
                                      ).copyWith(height: 1.3),
                                    ),
                                    const SizedBox(height: 12),
                                    Text(
                                      S.current.findDoctorsBookAppointmentEtc
                                          .trim(),
                                      style: MyTextStyle.montserratRegular(
                                        color: ColorRes.davyGrey,
                                        size: 14.5,
                                      ).copyWith(height: 1.55),
                                    ),
                                  ],
                                ),
                              ),
                              const Spacer(),
                              const SizedBox(height: 24),
                              TextButtonCustom(
                                onPressed: () =>
                                    Get.to(() => const RegistrationScreen()),
                                title: S.of(context).register,
                                titleColor: ColorRes.white,
                                backgroundColor: ColorRes.crystalBlue,
                                bottomSafeArea: false,
                              ),
                              const SizedBox(height: 12),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                ),
                                child: SizedBox(
                                  width: double.infinity,
                                  child: OutlinedButton(
                                    onPressed: () =>
                                        Get.to(() => const LoginScreen()),
                                    style: OutlinedButton.styleFrom(
                                      minimumSize: const Size(0, 56),
                                    ),
                                    child: Text.rich(
                                      TextSpan(
                                        text:
                                            '${S.of(context).alreadyHaveAnAccount.trimRight()} ',
                                        style: MyTextStyle.montserratRegular(
                                          color: ColorRes.davyGrey,
                                          size: 14,
                                        ),
                                        children: [
                                          TextSpan(
                                            text: S.of(context).logIn,
                                            style: MyTextStyle.montserratBold(
                                              color: ColorRes.crystalBlue,
                                              size: 14,
                                            ),
                                          ),
                                        ],
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 20),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
