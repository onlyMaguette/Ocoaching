import 'package:flutter/material.dart';
import 'package:patient_flutter/common/top_bar_area.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

class SpecialistsTopBar extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final VoidCallback onCloseBtnTap;

  const SpecialistsTopBar({
    super.key,
    required this.title,
    required this.onTap,
    required this.onCloseBtnTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 22),
      clipBehavior: Clip.antiAlias,
      decoration: const BoxDecoration(
        gradient: MyTextStyle.linearTopGradient,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
      ),
      child: SafeArea(
        bottom: false,
        child: Row(
          children: [
            TopBarIconButton(
              icon: Icons.arrow_back_ios_new_rounded,
              iconSize: 17,
              color: ColorRes.white,
              background: ColorRes.white.withValues(alpha: 0.14),
              onTap: onCloseBtnTap,
              semanticLabel: MaterialLocalizations.of(
                context,
              ).backButtonTooltip,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: MyTextStyle.montserratBold(
                  size: 18,
                  color: ColorRes.white,
                ).copyWith(decoration: TextDecoration.none),
              ),
            ),
            const SizedBox(width: 12),
            TopBarIconButton(
              icon: Icons.tune_rounded,
              iconSize: 20,
              color: ColorRes.white,
              background: ColorRes.white.withValues(alpha: 0.14),
              onTap: onTap,
            ),
          ],
        ),
      ),
    );
  }
}
