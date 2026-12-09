import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/custom_ui.dart';
import 'package:patient_flutter/common/pressable.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/model/appointment/fetch_appointment.dart';
import 'package:patient_flutter/screen/appointment_detail_screen/appointment_detail_screen.dart';
import 'package:patient_flutter/utils/app_theme.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/const_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

class TodayAppointment extends StatelessWidget {
  final List<AppointmentData>? appointments;

  const TodayAppointment({super.key, this.appointments});

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: (appointments?.length ?? 0) > 0 ? true : false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
            child: Text(
              S.current.appointmentsForToday,
              style: MyTextStyle.montserratBold(
                size: 17,
                color: ColorRes.charcoalGrey,
              ),
            ),
          ),
          ListView.builder(
            primary: false,
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            itemCount: appointments?.length,
            itemBuilder: (context, index) {
              AppointmentData? appointment = appointments?[index];
              return Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
                child: Pressable(
                  onTap: () {
                    Get.to(
                      () => const AppointmentDetailScreen(),
                      arguments: appointment?.id,
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      gradient: MyTextStyle.linearTopGradient,
                      borderRadius: BorderRadius.circular(22),
                      boxShadow: AppDecor.strongShadow,
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: CachedNetworkImage(
                            imageUrl:
                                '${ConstRes.itemBaseURL}${appointment?.doctor?.image}',
                            height: 84,
                            width: 84,
                            fit: BoxFit.cover,
                            errorWidget: (context, url, error) {
                              return CustomUi.doctorPlaceHolder(
                                gender: appointment?.doctor?.gender,
                                height: 84,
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
                              Text(
                                appointment?.doctor?.name ?? S.current.unKnown,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: MyTextStyle.montserratExtraBold(
                                  size: 16,
                                  color: ColorRes.white,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                (appointment?.doctor?.degrees ?? '')
                                    .toUpperCase(),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: MyTextStyle.montserratMedium(
                                  size: 11,
                                  color: ColorRes.white.withValues(alpha: 0.7),
                                ),
                              ),
                              const SizedBox(height: 10),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: ColorRes.white.withValues(alpha: 0.14),
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Icons.schedule_rounded,
                                      size: 15,
                                      color: ColorRes.white,
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      CustomUi.convert24HoursInto12Hours(
                                        appointment?.time,
                                      ).toUpperCase(),
                                      style: MyTextStyle.montserratSemiBold(
                                        size: 13,
                                        color: ColorRes.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.chevron_right_rounded,
                          color: ColorRes.white,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
