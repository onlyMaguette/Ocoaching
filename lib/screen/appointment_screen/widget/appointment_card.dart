import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/custom_ui.dart';
import 'package:patient_flutter/common/pressable.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/model/appointment/fetch_appointment.dart';
import 'package:patient_flutter/model/doctor/fetch_doctor.dart';
import 'package:patient_flutter/screen/appointment_screen/widget/qr_code_screen.dart';
import 'package:patient_flutter/utils/app_theme.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/const_res.dart';
import 'package:patient_flutter/utils/extention.dart';
import 'package:patient_flutter/utils/my_text_style.dart';
import 'package:patient_flutter/utils/update_res.dart';

class AppointmentCard extends StatelessWidget {
  final AppointmentData? appointmentData;

  const AppointmentCard({super.key, this.appointmentData});

  @override
  Widget build(BuildContext context) {
    Doctor? doctor = appointmentData?.doctor;
    final status = appointmentData?.status;
    final Color statusColor = status == 0
        ? ColorRes.havelockBlue
        : status == 1
        ? ColorRes.mangoOrange
        : status == 2
        ? ColorRes.mediumGreen
        : status == 3
        ? ColorRes.davyGrey
        : ColorRes.lightRed;
    final IconData statusIcon = status == 0
        ? Icons.hourglass_top_rounded
        : status == 1
        ? Icons.check_circle_outline_rounded
        : status == 2
        ? Icons.task_alt_rounded
        : status == 3
        ? Icons.block_rounded
        : Icons.cancel_outlined;
    final String statusText = status == 0
        ? S.current.waitingForConfirmation
        : status == 1
        ? S.current.accepted
        : status == 2
        ? S.current.completed
        : status == 3
        ? S.current.declined
        : S.current.cancelled;
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 6, 20, 8),
      decoration: AppDecor.card(radius: 22),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: doctor?.image == null || doctor!.image!.isEmpty
                      ? CustomUi.userPlaceHolder(
                          gender: doctor?.gender ?? 0,
                          height: 72,
                        )
                      : CachedNetworkImage(
                          imageUrl: '${ConstRes.itemBaseURL}${doctor.image}',
                          width: 72,
                          height: 72,
                          fit: BoxFit.cover,
                          errorWidget: (context, error, stackTrace) {
                            return CustomUi.userPlaceHolder(
                              gender: doctor.gender ?? 0,
                              height: 72,
                            );
                          },
                        ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        doctor?.name ?? S.current.unKnown,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: MyTextStyle.montserratBold(
                          size: 15.5,
                          color: ColorRes.charcoalGrey,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        doctor?.designation ?? '',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: MyTextStyle.montserratMedium(
                          size: 12.5,
                          color: ColorRes.havelockBlue,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(
                            Icons.event_rounded,
                            size: 14,
                            color: ColorRes.battleshipGrey,
                          ),
                          const SizedBox(width: 5),
                          Expanded(
                            child: Text(
                              '${(appointmentData?.date ?? createdDate).dateParse(eeeMmmDdYyyy)} · ${CustomUi.convert24HoursInto12Hours(appointmentData?.time)}',
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: MyTextStyle.montserratMedium(
                                size: 12.5,
                                color: ColorRes.battleshipGrey,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Visibility(
                  visible:
                      appointmentData?.status == 0 ||
                      appointmentData?.status == 1,
                  child: Padding(
                    padding: const EdgeInsetsDirectional.only(start: 8),
                    child: Pressable(
                      scale: 0.9,
                      onTap: () {
                        Get.bottomSheet(
                          QrCodeSheet(appointmentId: appointmentData?.id),
                          isScrollControlled: true,
                        );
                      },
                      child: Container(
                        height: 44,
                        width: 44,
                        decoration: BoxDecoration(
                          color: ColorRes.iceberg,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(
                          Icons.qr_code_2_rounded,
                          color: ColorRes.crystalBlue,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.08),
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(22),
              ),
            ),
            child: Row(
              children: [
                Icon(statusIcon, size: 16, color: statusColor),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    statusText,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: MyTextStyle.montserratSemiBold(
                      color: statusColor,
                      size: 12.5,
                    ),
                  ),
                ),
                const Icon(
                  Icons.chevron_right_rounded,
                  size: 18,
                  color: ColorRes.silver,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
