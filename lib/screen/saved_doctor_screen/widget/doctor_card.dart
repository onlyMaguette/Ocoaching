import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:patient_flutter/common/custom_ui.dart';
import 'package:patient_flutter/common/pressable.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/model/doctor/fetch_doctor.dart';
import 'package:patient_flutter/utils/app_theme.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/const_res.dart';
import 'package:patient_flutter/utils/extention.dart';
import 'package:patient_flutter/utils/my_text_style.dart';
import 'package:patient_flutter/utils/update_res.dart';

class DoctorCard extends StatelessWidget {
  final int index;
  final bool isBookMarkVisible;
  final Color color;
  final VoidCallback onTap;
  final Doctor? doctors;
  final bool? isBookMark;
  final Function(int? doctorId) onBookMarkTap;

  const DoctorCard({
    super.key,
    required this.index,
    this.isBookMarkVisible = true,
    this.color = ColorRes.whiteSmoke,
    required this.onTap,
    this.doctors,
    required this.onBookMarkTap,
    this.isBookMark = false,
  });

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      child: Container(
        decoration: AppDecor.card(radius: 20),
        margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 20),
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: doctors?.image == null || doctors!.image!.isEmpty
                  ? CustomUi.userPlaceHolder(
                      gender: doctors?.gender == 0 ? 0 : 1,
                      height: 76,
                    )
                  : CachedNetworkImage(
                      imageUrl:
                          '${ConstRes.itemBaseURL}${doctors?.image ?? ''}',
                      height: 76,
                      width: 76,
                      fit: BoxFit.cover,
                      errorWidget: (context, url, error) {
                        return CustomUi.doctorPlaceHolder(
                          height: 76,
                          gender: doctors?.gender,
                          radius: 16,
                        );
                      },
                    ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          doctors?.name ?? S.current.unKnown,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: MyTextStyle.montserratBold(
                            size: 15.5,
                            color: ColorRes.charcoalGrey,
                          ),
                        ),
                      ),
                      Visibility(
                        visible:
                            doctors?.rating == null || doctors?.rating == 0.0
                            ? false
                            : true,
                        child: FittedBox(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              color: ColorRes.star.withValues(alpha: 0.14),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.star_rounded,
                                  color: ColorRes.star,
                                  size: 16,
                                ),
                                const SizedBox(width: 3),
                                Text(
                                  doctors?.rating
                                          ?.toStringAsFixed(1)
                                          .toString()
                                          .replaceAll('0.0', '0') ??
                                      '0',
                                  style: MyTextStyle.montserratBold(
                                    size: 12.5,
                                    color: ColorRes.charcoalGrey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Text(
                    doctors?.designation ?? '',
                    style: MyTextStyle.montserratMedium(
                      size: 12.5,
                      color: ColorRes.havelockBlue,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  Visibility(
                    visible: !isBookMarkVisible,
                    child: const SizedBox(height: 3),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: RichText(
                          text: TextSpan(
                            text: "${S.current.expShort} :",
                            style: MyTextStyle.montserratRegular(
                              size: 13,
                              color: ColorRes.battleshipGrey,
                            ),
                            children: [
                              TextSpan(
                                text:
                                    ' ${doctors?.experienceYear ?? 0} ${S.current.years}  ',
                                style: MyTextStyle.montserratSemiBold(
                                  size: 13,
                                  color: ColorRes.battleshipGrey,
                                ),
                              ),
                              TextSpan(
                                text: '${S.current.fees} :',
                                style: MyTextStyle.montserratRegular(
                                  size: 13,
                                  color: ColorRes.battleshipGrey,
                                ),
                              ),
                              TextSpan(
                                text:
                                    ' $dollar${(doctors?.consultationFee ?? 0).numFormat}',
                                style: MyTextStyle.montserratSemiBold(
                                  size: 13,
                                  color: ColorRes.battleshipGrey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Visibility(
                        visible: isBookMarkVisible,
                        child: InkWell(
                          customBorder: const CircleBorder(),
                          onTap: () => onBookMarkTap(doctors?.id),
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 250),
                            transitionBuilder:
                                (Widget child, Animation<double> animation) {
                                  return ScaleTransition(
                                    scale: animation,
                                    child: child,
                                  );
                                },
                            child: const Padding(
                              padding: EdgeInsets.all(4),
                              child: Icon(
                                Icons.bookmark_rounded,
                                // key: ValueKey<bool>(isBookMark!),
                                size: 22,
                                color: ColorRes.havelockBlue,
                              ),
                            ),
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
    );
  }
}
