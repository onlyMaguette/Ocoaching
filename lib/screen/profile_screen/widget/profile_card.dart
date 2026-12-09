import 'package:flutter/material.dart';
import 'package:patient_flutter/utils/app_theme.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

/// Ligne de menu du profil : pastille d'icône, libellé et chevron.
class ProfileCard extends StatelessWidget {
  final String title;
  final Color cardColor;
  final Color textColor;
  final VoidCallback onTap;
  final IconData icon;

  const ProfileCard({
    super.key,
    required this.title,
    this.cardColor = ColorRes.whiteSmoke,
    this.textColor = ColorRes.davyGrey,
    this.icon = Icons.chevron_right_rounded,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isTinted = cardColor != ColorRes.whiteSmoke;
    final fg = isTinted ? textColor : ColorRes.charcoalGrey;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              Container(
                height: 38,
                width: 38,
                decoration: BoxDecoration(
                  color: isTinted ? cardColor : ColorRes.iceberg,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  icon,
                  size: 20,
                  color: isTinted ? textColor : ColorRes.crystalBlue,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: MyTextStyle.montserratSemiBold(size: 14.5, color: fg),
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                size: 22,
                color: isTinted
                    ? textColor.withValues(alpha: 0.6)
                    : ColorRes.silver,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Regroupe des [ProfileCard] dans une carte arrondie avec séparateurs.
class ProfileGroup extends StatelessWidget {
  final List<Widget> children;

  const ProfileGroup({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 14),
      clipBehavior: Clip.antiAlias,
      decoration: AppDecor.card(radius: AppDecor.radiusL),
      child: Column(
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0)
              const Divider(
                height: 1,
                indent: 66,
                endIndent: 14,
                color: ColorRes.aquaHaze,
              ),
            children[i],
          ],
        ],
      ),
    );
  }
}
