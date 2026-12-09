import 'package:flutter/material.dart';
import 'package:patient_flutter/common/brand_mark.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

/// En-tête des onglets principaux : grand titre aligné à gauche et monogramme.
class DashboardTopBarTitle extends StatelessWidget {
  final String title;

  const DashboardTopBarTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: ColorRes.snowDrift,
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 10),
      child: SafeArea(
        bottom: false,
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: MyTextStyle.montserratExtraBold(
                  size: 26,
                  color: ColorRes.charcoalGrey,
                ),
              ),
            ),
            Container(
              height: 40,
              width: 40,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                color: ColorRes.crystalBlue,
                shape: BoxShape.circle,
              ),
              child: const BrandMark(size: 22),
            ),
          ],
        ),
      ),
    );
  }
}
