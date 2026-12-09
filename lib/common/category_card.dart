import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/pressable.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/model/home/home.dart';
import 'package:patient_flutter/utils/app_theme.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/const_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

class CategoryCard extends StatelessWidget {
  final Categories? categories;
  final VoidCallback onTap;

  const CategoryCard({super.key, this.categories, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(6),
      child: Pressable(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: AppDecor.card(radius: 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 44,
                width: 44,
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: ColorRes.iceberg,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: CachedNetworkImage(
                  imageUrl:
                      '${ConstRes.itemBaseURL}${categories?.image ?? ' '}',
                  color: ColorRes.crystalBlue,
                  errorWidget: (context, url, error) {
                    return const Icon(
                      Icons.self_improvement_rounded,
                      color: ColorRes.crystalBlue,
                      size: 22,
                    );
                  },
                ),
              ),
              const Spacer(),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      (categories?.title ?? S.current.unKnown)
                              .capitalizeFirst ??
                          '',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: MyTextStyle.montserratBold(
                        size: 13.5,
                        color: ColorRes.charcoalGrey,
                      ).copyWith(height: 1.25),
                    ),
                  ),
                  const Icon(
                    Icons.arrow_forward_rounded,
                    size: 16,
                    color: ColorRes.battleshipGrey,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
