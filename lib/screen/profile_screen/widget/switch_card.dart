import 'package:flutter/material.dart';
import 'package:patient_flutter/utils/app_theme.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

class SwitchCard extends StatelessWidget {
  final String title;
  final String title2;
  final AlignmentGeometry alignment;
  final bool enable;
  final VoidCallback onTap;
  final VoidCallback onNotificationTap;

  const SwitchCard({
    super.key,
    required this.title,
    required this.title2,
    required this.alignment,
    required this.enable,
    required this.onTap,
    required this.onNotificationTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 14),
      decoration: AppDecor.card(radius: AppDecor.radiusL),
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: [
          Expanded(
            child: InkWell(
              onTap: onNotificationTap,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 14, 8, 14),
                child: Row(
                  children: [
                    Container(
                      height: 38,
                      width: 38,
                      decoration: BoxDecoration(
                        color: ColorRes.iceberg,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.notifications_none_rounded,
                        size: 20,
                        color: ColorRes.crystalBlue,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: MyTextStyle.montserratSemiBold(
                              size: 14.5,
                              color: ColorRes.charcoalGrey,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            title2,
                            style: MyTextStyle.montserratRegular(
                              size: 12,
                              color: ColorRes.battleshipGrey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Semantics(
            toggled: enable,
            button: true,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onTap,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(6, 14, 16, 14),
                child: AnimatedContainer(
                  height: 30,
                  width: 50,
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  alignment: alignment,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    color: enable ? ColorRes.crystalBlue : ColorRes.lightGrey,
                  ),
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutCubic,
                  child: Container(
                    height: 24,
                    width: 24,
                    decoration: BoxDecoration(
                      color: ColorRes.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: ColorRes.black.withValues(alpha: 0.15),
                          blurRadius: 4,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
