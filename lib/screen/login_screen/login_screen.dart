import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/splash_top_bar.dart';
import 'package:patient_flutter/common/text_button_custom.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/screen/login_screen/login_screen_controller.dart';
import 'package:patient_flutter/screen/registration_screen/registration_screen.dart';
import 'package:patient_flutter/utils/app_theme.dart';
import 'package:patient_flutter/utils/asset_res.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = LoginScreenController();
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppTheme.darkOverlay.copyWith(
        systemNavigationBarColor: ColorRes.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: ColorRes.white,
        body: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AuthHeroImage(
                image: AssetRes.doctor5,
                height: Get.height / 2.9,
                showBack: true,
              ),
              const SizedBox(height: 26),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  S.of(context).login,
                  style: MyTextStyle.montserratExtraBold(
                    color: ColorRes.charcoalGrey,
                    size: 26,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              GetBuilder(
                init: controller,
                builder: (controller) {
                  return Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          children: [
                            TextWithTextField(
                              title: S.of(context).email,
                              controller: controller.emailController,
                              keyboardType: TextInputType.emailAddress,
                              prefixIcon: Icons.mail_outline_rounded,
                            ),
                            TextWithTextField(
                              title: S.of(context).password,
                              controller: controller.passwordController,
                              keyboardType: TextInputType.visiblePassword,
                              onChangedPasswordVisibility:
                                  controller.onChangePassword,
                              isSuffixVisible: true,
                              obSecure: controller.isPasswordVisible,
                              passwordVisible: controller.isPasswordVisible,
                              prefixIcon: Icons.lock_outline_rounded,
                            ),
                            Align(
                              alignment: AlignmentDirectional.centerEnd,
                              child: TextButton(
                                onPressed: controller.onForgotPasswordClick,
                                child: Text(
                                  S.of(context).forgetPassword,
                                  style: MyTextStyle.montserratSemiBold(
                                    size: 14,
                                    color: ColorRes.havelockBlue,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),
                      TextButtonCustom(
                        onPressed: () {
                          if (controller.emailController.text.trim().isEmpty ||
                              controller.passwordController.text
                                  .trim()
                                  .isEmpty) {
                            // Redirection vers la page CompleteRegistrationScreen si les champs sont vides
                            controller
                                .redirectToredirectCompleteRegistrationScreen();
                          } else {
                            // Sinon, appeler la fonction de connexion
                            controller.onLoginClick();
                          }
                        },
                        title: S.of(context).login,
                        titleColor: ColorRes.white,
                        backgroundColor: ColorRes.crystalBlue,
                        bottomSafeArea: false,
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 28),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: PolicyText(),
              ),
              SafeArea(top: false, child: const SizedBox(height: 24)),
            ],
          ),
        ),
      ),
    );
  }
}
