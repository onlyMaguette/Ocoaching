import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/custom_ui.dart';
import 'package:patient_flutter/common/pressable.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/model/doctor/fetch_doctor.dart';
import 'package:patient_flutter/utils/app_theme.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/const_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

class BestDoctorProfileCard extends StatelessWidget {
  final Doctor? doctor;
  final Function(Doctor? doctor) onDoctorCardTap;

  const BestDoctorProfileCard({
    super.key,
    this.doctor,
    required this.onDoctorCardTap,
  });

  @override
  Widget build(BuildContext context) {
    final hasRating = !(doctor?.rating == null || doctor?.rating == 0.0);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      child: Pressable(
        onTap: () {
          onDoctorCardTap(doctor);
        },
        child: AspectRatio(
          aspectRatio: 0.78,
          child: Container(
            decoration: AppDecor.card(radius: 22),
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: CachedNetworkImage(
                            imageUrl: '${ConstRes.itemBaseURL}${doctor?.image}',
                            fit: BoxFit.cover,
                            width: double.infinity,
                            errorWidget: (context, url, error) {
                              return CustomUi.doctorPlaceHolder(
                                gender: doctor?.gender,
                                height: Get.width / 2.6,
                                radius: 16,
                              );
                            },
                          ),
                        ),
                      ),
                      if (hasRating)
                        PositionedDirectional(
                          top: 8,
                          start: 8,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: ColorRes.white.withValues(alpha: 0.95),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.star_rounded,
                                  color: ColorRes.star,
                                  size: 15,
                                ),
                                const SizedBox(width: 3),
                                Text(
                                  doctor?.rating
                                          ?.toStringAsFixed(1)
                                          .toString()
                                          .replaceAll('0.0', '0') ??
                                      '',
                                  style: MyTextStyle.montserratBold(
                                    size: 12,
                                    color: ColorRes.charcoalGrey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(4, 10, 4, 4),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        doctor?.name ?? S.current.unKnown,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: MyTextStyle.montserratBold(
                          size: 14,
                          color: ColorRes.charcoalGrey,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          const Icon(
                            Icons.workspace_premium_outlined,
                            size: 14,
                            color: ColorRes.battleshipGrey,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              '${S.current.exp}: ${doctor?.experienceYear ?? 0} ${S.current.years}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: MyTextStyle.montserratMedium(
                                size: 11.5,
                                color: ColorRes.battleshipGrey,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
