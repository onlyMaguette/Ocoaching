import 'package:flutter/material.dart';
import 'package:patient_flutter/common/pressable.dart';
import 'package:patient_flutter/utils/app_theme.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

/// Bouton principal pleine largeur.
class TextButtonCustom extends StatelessWidget {
  final VoidCallback onPressed;
  final String title;
  final Color titleColor;
  final Color backgroundColor;
  final double bottomMargin;
  final bool bottomSafeArea;
  final double horizontalPadding;

  const TextButtonCustom({
    super.key,
    required this.onPressed,
    required this.title,
    required this.titleColor,
    required this.backgroundColor,
    this.bottomMargin = 0,
    this.bottomSafeArea = true,
    this.horizontalPadding = 20,
  });

  @override
  Widget build(BuildContext context) {
    final isBrand = backgroundColor == ColorRes.crystalBlue;
    return SafeArea(
      top: false,
      bottom: bottomSafeArea,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          horizontalPadding,
          0,
          horizontalPadding,
          bottomMargin,
        ),
        child: Semantics(
          button: true,
          child: Pressable(
            onTap: onPressed,
            haptic: true,
            child: Container(
              height: 56,
              width: double.infinity,
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: isBrand ? null : backgroundColor,
                gradient: isBrand ? MyTextStyle.linearTopGradient : null,
                borderRadius: BorderRadius.circular(AppDecor.radiusM),
                boxShadow: isBrand
                    ? [
                        BoxShadow(
                          color: ColorRes.crystalBlue.withValues(alpha: 0.25),
                          blurRadius: 18,
                          offset: const Offset(0, 8),
                        ),
                      ]
                    : null,
              ),
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: MyTextStyle.montserratSemiBold(
                  size: 15.5,
                  color: titleColor,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
