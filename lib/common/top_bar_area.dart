import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/pressable.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

/// En-tête des écrans secondaires : bouton retour arrondi, titre centré.
class TopBarArea extends StatelessWidget {
  final String title;
  final Function()? onQrCodeTap;
  final bool isQrCodeVisible;

  const TopBarArea({
    super.key,
    required this.title,
    this.isQrCodeVisible = false,
    this.onQrCodeTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: ColorRes.white,
        border: Border(bottom: BorderSide(color: ColorRes.mercury)),
      ),
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: 44,
          child: Row(
            children: [
              TopBarIconButton(
                icon: Icons.arrow_back_ios_new_rounded,
                iconSize: 17,
                onTap: () => Get.back(),
                semanticLabel: MaterialLocalizations.of(
                  context,
                ).backButtonTooltip,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: MyTextStyle.montserratBold(
                    size: 17,
                    color: ColorRes.charcoalGrey,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              isQrCodeVisible
                  ? TopBarIconButton(
                      icon: Icons.qr_code_2_rounded,
                      onTap: onQrCodeTap,
                    )
                  : const SizedBox(width: 44),
            ],
          ),
        ),
      ),
    );
  }
}

/// Bouton icône rond utilisé dans les en-têtes.
class TopBarIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  final double iconSize;
  final Color color;
  final Color background;
  final String? semanticLabel;

  const TopBarIconButton({
    super.key,
    required this.icon,
    this.onTap,
    this.iconSize = 21,
    this.color = ColorRes.charcoalGrey,
    this.background = ColorRes.whiteSmoke,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: semanticLabel,
      child: Pressable(
        onTap: onTap,
        scale: 0.9,
        child: Container(
          height: 44,
          width: 44,
          decoration: BoxDecoration(color: background, shape: BoxShape.circle),
          child: Icon(icon, size: iconSize, color: color),
        ),
      ),
    );
  }
}
