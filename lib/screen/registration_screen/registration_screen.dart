import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/common_fun.dart';
import 'package:patient_flutter/common/text_button_custom.dart';
import 'package:patient_flutter/common/top_bar_area.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/screen/registration_screen/registration_screen_controller.dart';
import 'package:patient_flutter/utils/app_theme.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/const_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

class RegistrationScreen extends StatelessWidget {
  const RegistrationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(RegistrationScreenController()); // Use Get.put instead of new

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TopBarArea(title: S.of(context).registration),
          Expanded(
            child: Scrollbar(
              child: SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  child: GetBuilder<RegistrationScreenController>(
                    builder: (controller) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 22),

                          // Coach Category
                          _ChoiceTile(
                            title: Text(
                              S.of(context).iAmACoach, // Text for the option
                              style: MyTextStyle.montserratMedium(
                                size: 14,
                                color: ColorRes.charcoalGrey,
                              ),
                            ),
                            value: controller.isCoach.value,
                            onChanged: (newValue) {
                              controller.toggleCoach(newValue ?? false);
                              if (newValue != null) {
                                controller.showCertifyAndAgreeOptions();
                                updateUserIsCoach(newValue);
                              } else {
                                controller.hideCertifyAndAgreeOptions();
                              }
                            },
                          ),

                          // Mental Coach Category
                          _ChoiceTile(
                            title: Text(
                              S.of(context).iAmAMentalCoach,
                              style: MyTextStyle.montserratMedium(
                                size: 14,
                                color: ColorRes.charcoalGrey,
                              ),
                            ),
                            value: controller.isMentalCoach.value,
                            onChanged: (newValue) {
                              controller.toggleMentalCoach(newValue ?? false);
                              if (newValue != null) {
                                controller.showCertifyAndAgreeOptions();
                              } else {
                                controller.hideCertifyAndAgreeOptions();
                              }
                            },
                          ),

                          // Hypnotherapist Category
                          _ChoiceTile(
                            title: Text(
                              S.of(context).iAmAHypnotherapist,
                              style: MyTextStyle.montserratMedium(
                                size: 14,
                                color: ColorRes.charcoalGrey,
                              ),
                            ),
                            value: controller.isHypnotherapist.value,
                            onChanged: (newValue) {
                              controller.toggleHypnotherapist(
                                newValue ?? false,
                              );
                              if (newValue != null) {
                                controller.showCertifyAndAgreeOptions();
                              } else {
                                controller.hideCertifyAndAgreeOptions();
                              }
                            },
                          ),

                          // Conditional options for Coach
                          Visibility(
                            visible: controller.isCoach.value,
                            child: _buildCertifyAndAgreeOptions(
                              context,
                              controller,
                            ),
                          ),

                          // Conditional options for Mental Coach
                          Visibility(
                            visible: controller.isMentalCoach.value,
                            child: _buildCertifyAndAgreeOptions(
                              context,
                              controller,
                            ),
                          ),

                          // Conditional options for Hypnotherapist
                          Visibility(
                            visible: controller.isHypnotherapist.value,
                            child: _buildCertifyAndAgreeOptions(
                              context,
                              controller,
                            ),
                          ),

                          const SizedBox(height: 24),

                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: ColorRes.iceberg.withValues(alpha: 0.6),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Icon(
                                  Icons.info_outline_rounded,
                                  size: 20,
                                  color: ColorRes.tuftsBlue,
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    S.of(context).please,
                                    style: MyTextStyle.montserratMedium(
                                      size: 13.5,
                                      color: ColorRes.davyGrey,
                                    ).copyWith(height: 1.45),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),

                          TextWithTextField(
                            title: S.of(context).fullname,
                            controller: controller.fullNameController,
                            isError: controller.fullnameError,
                            textCapitalization: TextCapitalization.sentences,
                          ),
                          TextWithTextField(
                            title: S.of(context).email,
                            controller: controller.emailController,
                            isError: controller.emailError,
                            keyboardType: TextInputType.emailAddress,
                          ),
                          TextWithTextField(
                            title: S.of(context).password,
                            controller: controller.passwordController,
                            isError: controller.passwordError,
                            keyboardType: TextInputType.visiblePassword,
                            onChangedPasswordVisibility:
                                controller.onChangePassword,
                            isSuffixVisible: true,
                            obSecure: controller.isPasswordVisible,
                            passwordVisible: controller.isPasswordVisible,
                          ),
                          TextWithTextField(
                            title: S.of(context).retypePassword,
                            controller: controller.reTypePasswordController,
                            isError: controller.reTypePasswordError,
                            keyboardType: TextInputType.visiblePassword,
                            onChangedPasswordVisibility:
                                controller.onChangedReTypePassword,
                            isSuffixVisible: true,
                            obSecure: controller.isReTypePasswordVisible,
                            passwordVisible: controller.isReTypePasswordVisible,
                          ),
                          const SizedBox(height: 28),

                          TextButtonCustom(
                            onPressed: controller.onRegisterClick,
                            title: S.of(context).register,
                            titleColor: ColorRes.white,
                            backgroundColor: ColorRes.crystalBlue,
                            horizontalPadding: 0,
                          ),
                          const SizedBox(height: 20),
                          const PolicyText(),
                          SizedBox(height: AppBar().preferredSize.height / 3),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCertifyAndAgreeOptions(
    BuildContext context,
    RegistrationScreenController controller,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _ChoiceTile(
          title: Text(
            S.of(context).iCertifyThatIHoldACertification,
            style: MyTextStyle.montserratMedium(
              size: 13.5,
              color: ColorRes.charcoalGrey,
            ),
          ),
          value: controller.isCertified,
          onChanged: (newValue) {
            controller.toggleCertification(newValue ?? false);
          },
        ),
        _ChoiceTile(
          title: Text(
            S.of(context).iHaveReadAndAgreeToTheOcoachingCode,
            style: MyTextStyle.montserratMedium(
              size: 13.5,
              color: ColorRes.charcoalGrey,
            ),
          ),
          value: controller.isCodeApproved,
          onChanged: (newValue) {
            controller.toggleCodeApproval(newValue ?? false);
          },
        ),
        TextButtonCustom(
          onPressed: () {
            controller.uploadRNCPDocument();
          },
          title: S.of(context).uploadRNCPDocument,
          titleColor: ColorRes.tuftsBlue,
          backgroundColor: ColorRes.iceberg,
          horizontalPadding: 0,
          bottomMargin: 8,
        ),
      ],
    );
  }
}

void updateUserStatus(String field, bool value) async {
  try {
    // Récupérer l'utilisateur actuellement authentifié
    User? user = FirebaseAuth.instance.currentUser;

    if (user != null) {
      // Accéder au document de l'utilisateur dans Firestore
      DocumentReference userDoc = FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid);

      // Vérifier si le document existe
      var docSnapshot = await userDoc.get();

      if (docSnapshot.exists) {
        // Le document existe, mettre à jour le champ spécifié
        await userDoc.update({field: value});
      } else {
        // Le document n'existe pas, le créer avec l'ID utilisateur et les données initiales
        await userDoc.set({field: value});
      }

      debugPrint('User status updated successfully!');
    } else {
      debugPrint('No user authenticated');
    }
  } catch (e) {
    debugPrint('Error updating user status: $e');
    // Gérer l'erreur
  }
}

// Utilisation des fonctions
void updateUserIsCoach(bool isCoach) {
  updateUserStatus('isCoach', isCoach);
}

void updateUserIsMentalCoach(bool isMentalCoach) {
  updateUserStatus('isMentalCoach', isMentalCoach);
}

void updateUserIsHypnotherapist(bool isHypnotherapist) {
  updateUserStatus('isHypnotherapist', isHypnotherapist);
}

class TextWithTextField extends StatelessWidget {
  final String title;
  final TextEditingController controller;
  final bool isError;
  final bool obSecure;
  final TextCapitalization textCapitalization;
  final TextInputType? keyboardType;
  final bool isSuffixVisible;
  final bool passwordVisible;
  final VoidCallback? onChangedPasswordVisibility;
  final TextStyle? titleStyle; // Ajout d'un style pour le titre
  final IconData? prefixIcon;

  const TextWithTextField({
    super.key,
    required this.title,
    required this.controller,
    this.isError = false,
    this.obSecure = false,
    this.textCapitalization = TextCapitalization.none,
    this.keyboardType,
    this.isSuffixVisible = false,
    this.passwordVisible = false,
    this.onChangedPasswordVisibility,
    this.titleStyle, // Ajout d'un style pour le titre
    this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 4, bottom: 8),
            child: Text(
              title,
              style:
                  titleStyle ??
                  MyTextStyle.montserratSemiBold(
                    size: 13.5,
                    color: ColorRes.davyGrey,
                  ),
            ),
          ),
          TextField(
            controller: controller,
            decoration: InputDecoration(
              filled: true,
              fillColor: isError ? ColorRes.pinkLace : ColorRes.whiteSmoke,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
              border: AppDecor.inputBorder(Colors.transparent),
              enabledBorder: AppDecor.inputBorder(
                isError ? ColorRes.lightRed : Colors.transparent,
                1.2,
              ),
              focusedBorder: AppDecor.inputBorder(
                isError ? ColorRes.lightRed : ColorRes.crystalBlue,
                1.4,
              ),
              prefixIcon: prefixIcon == null
                  ? null
                  : Icon(prefixIcon, size: 20, color: ColorRes.battleshipGrey),
              suffixIconColor: ColorRes.battleshipGrey,
              suffixIcon: !isSuffixVisible
                  ? null
                  : IconButton(
                      icon: Icon(
                        passwordVisible
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        size: 20,
                      ),
                      onPressed: onChangedPasswordVisibility,
                    ),
            ),
            style: MyTextStyle.montserratSemiBold(
              size: 15,
              color: ColorRes.charcoalGrey,
            ),
            obscureText: obSecure,
            keyboardType: keyboardType,
            textCapitalization: textCapitalization,
            cursorColor: ColorRes.crystalBlue,
          ),
        ],
      ),
    );
  }
}

class PolicyText extends StatelessWidget {
  const PolicyText({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          text: S.of(context).byProceedingForwardYouAgreeToThen,
          style: MyTextStyle.montserratRegular(
            size: 12,
            color: ColorRes.battleshipGrey,
          ),
          children: [
            TextSpan(
              text: S.of(context).privacyPolicy,
              style: MyTextStyle.montserratBold(
                size: 12,
                color: ColorRes.crystalBlue,
              ),
              recognizer: TapGestureRecognizer()
                ..onTap = () async {
                  CommonFun.loadUrl(url: ConstRes.privacyPolicy);
                },
            ),
            TextSpan(
              text: ' ${S.of(context).and} ',
              style: MyTextStyle.montserratRegular(
                size: 12,
                color: ColorRes.battleshipGrey,
              ),
            ),
            TextSpan(
              text: S.of(context).termsConditions,
              style: MyTextStyle.montserratBold(
                size: 12,
                color: ColorRes.crystalBlue,
              ),
              recognizer: TapGestureRecognizer()
                ..onTap = () async {
                  CommonFun.loadUrl(url: ConstRes.termsOfUse);
                },
            ),
          ],
        ),
      ),
    );
  }
}

/// Case à cocher présentée sous forme de carte sélectionnable.
class _ChoiceTile extends StatelessWidget {
  final Widget title;
  final bool? value;
  final ValueChanged<bool?> onChanged;

  const _ChoiceTile({
    required this.title,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final selected = value ?? false;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: selected
            ? ColorRes.iceberg.withValues(alpha: 0.55)
            : ColorRes.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: selected ? ColorRes.crystalBlue : ColorRes.mercury,
          width: selected ? 1.4 : 1,
        ),
      ),
      child: CheckboxListTile(
        title: DefaultTextStyle.merge(
          style: MyTextStyle.montserratMedium(
            size: 14,
            color: ColorRes.charcoalGrey,
          ),
          child: title,
        ),
        value: value,
        onChanged: onChanged,
        controlAffinity: ListTileControlAffinity.leading,
        activeColor: ColorRes.crystalBlue,
        checkboxShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}
