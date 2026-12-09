import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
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
        child: Container(
          width: 172,
          decoration: AppDecor.card(radius: 22),
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: CachedNetworkImage(
                      imageUrl: '${ConstRes.itemBaseURL}${doctor?.image}',
                      fit: BoxFit.cover,
                      width: 56,
                      height: 56,
                      errorWidget: (context, url, error) {
                        return CustomUi.doctorPlaceHolder(
                          gender: doctor?.gender,
                          height: 56,
                          radius: 18,
                        );
                      },
                    ),
                  ),
                  const Spacer(),
                  if (hasRating)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 7,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: ColorRes.star.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.star_rounded,
                            color: ColorRes.star,
                            size: 14,
                          ),
                          const SizedBox(width: 2),
                          Text(
                            doctor?.rating
                                    ?.toStringAsFixed(1)
                                    .toString()
                                    .replaceAll('0.0', '0') ??
                                '',
                            style: MyTextStyle.montserratBold(
                              size: 11.5,
                              color: ColorRes.charcoalGrey,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
              const Spacer(),
              Text(
                doctor?.name ?? S.current.unKnown,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: MyTextStyle.montserratBold(
                  size: 14.5,
                  color: ColorRes.charcoalGrey,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                doctor?.designation ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: MyTextStyle.montserratMedium(
                  size: 12,
                  color: ColorRes.havelockBlue,
                ),
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                decoration: BoxDecoration(
                  color: ColorRes.whiteSmoke,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.workspace_premium_outlined,
                      size: 14,
                      color: ColorRes.davyGrey,
                    ),
                    const SizedBox(width: 4),
                    Flexible(
                      child: Text(
                        '${S.current.exp}: ${doctor?.experienceYear ?? 0} ${S.current.years}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: MyTextStyle.montserratSemiBold(
                          size: 11,
                          color: ColorRes.davyGrey,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
