import 'package:flutter/material.dart';
import 'package:patient_flutter/utils/app_theme.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/font_res.dart';

/// Champ de saisie avec libellé, utilisé dans les formulaires.
class PatientTextField extends StatelessWidget {
  final double textFieldHeight;
  final String title;
  final String exampleTitle;
  final String hintTitle;
  final bool isExpand;
  final TextInputType textInputType;
  final TextEditingController controller;
  final Color textFieldColor;
  final String textFieldFontFamily;
  final TextStyle titleTextStyle;
  final FocusNode? focusNode;
  final bool isValid;
  final Color errorColor;

  const PatientTextField({
    super.key,
    this.textFieldHeight = 54,
    required this.title,
    required this.exampleTitle,
    required this.hintTitle,
    this.isExpand = false,
    this.textInputType = TextInputType.text,
    required this.controller,
    this.textFieldColor = ColorRes.charcoalGrey,
    this.textFieldFontFamily = FontRes.semiBold,
    this.focusNode,
    required this.titleTextStyle,
    this.isValid = false,
    this.errorColor = ColorRes.whiteSmoke,
  });

  @override
  Widget build(BuildContext context) {
    // `isValid` et `errorColor` signalent tous deux un champ en erreur.
    final hasError = isValid || errorColor != ColorRes.whiteSmoke;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: titleTextStyle.copyWith(
              fontFamily: FontRes.semiBold,
              fontSize: 13.5,
              color: ColorRes.davyGrey,
            ),
          ),
          const SizedBox(height: 8),
          AnimatedContainer(
            duration: AppDecor.fast,
            height: textFieldHeight < 54 && !isExpand ? 54 : textFieldHeight,
            decoration: BoxDecoration(
              color: isValid ? ColorRes.pinkLace : errorColor,
              border: Border.all(
                color: hasError ? ColorRes.lightRed : Colors.transparent,
                width: 1.2,
              ),
              borderRadius: BorderRadius.circular(AppDecor.radiusM),
            ),
            alignment: Alignment.center,
            child: TextField(
              controller: controller,
              focusNode: focusNode,
              expands: isExpand,
              minLines: isExpand ? null : 1,
              maxLines: isExpand ? null : 1,
              textAlignVertical: isExpand
                  ? TextAlignVertical.top
                  : TextAlignVertical.center,
              keyboardType: textInputType,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                isDense: true,
                filled: false,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: isExpand ? 14 : 0,
                ),
                counterText: "",
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                hintText: hintTitle,
                hintStyle: const TextStyle(
                  fontFamily: FontRes.medium,
                  color: ColorRes.silverChalice,
                ),
              ),
              style: TextStyle(
                fontFamily: textFieldFontFamily,
                color: textFieldColor,
                fontSize: 15,
              ),
              cursorColor: ColorRes.crystalBlue,
              textCapitalization: TextCapitalization.sentences,
            ),
          ),
        ],
      ),
    );
  }
}
