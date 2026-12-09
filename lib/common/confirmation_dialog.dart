import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/brand_mark.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

class ConfirmationDialog extends StatelessWidget {
  final VoidCallback onPositiveBtn;
  final String title;
  final String? title2;
  final String positiveText;
  final double aspectRatio;
  final Color positiveTextColor;
  final String? negativeText;

  const ConfirmationDialog({
    super.key,
    required this.onPositiveBtn,
    required this.title,
    required this.positiveText,
    this.aspectRatio = 1 / 0.5,
    this.positiveTextColor = ColorRes.havelockBlue,
    this.negativeText,
    this.title2,
  });

  @override
  Widget build(BuildContext context) {
    final isDestructive =
        positiveTextColor == ColorRes.lightRed ||
        positiveTextColor == ColorRes.bittersweet ||
        positiveTextColor == ColorRes.ferrariRed;
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 28),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 26, 24, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 46,
              width: 46,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isDestructive ? ColorRes.pinkLace : ColorRes.crystalBlue,
                shape: BoxShape.circle,
              ),
              child: isDestructive
                  ? const Icon(
                      Icons.priority_high_rounded,
                      color: ColorRes.lightRed,
                    )
                  : const BrandMark(size: 24),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: MyTextStyle.montserratBold(
                color: ColorRes.charcoalGrey,
                size: 18,
              ),
            ),
            if ((title2 ?? '').isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                title2!,
                style: MyTextStyle.montserratRegular(
                  color: ColorRes.battleshipGrey,
                  size: 14,
                ),
              ),
            ],
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Get.back(),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(0, 50),
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      foregroundColor: ColorRes.charcoalGrey,
                    ),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        negativeText ?? S.current.cancel,
                        maxLines: 1,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: onPositiveBtn,
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(0, 50),
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      backgroundColor: isDestructive
                          ? ColorRes.lightRed
                          : ColorRes.crystalBlue,
                    ),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(positiveText, maxLines: 1),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
