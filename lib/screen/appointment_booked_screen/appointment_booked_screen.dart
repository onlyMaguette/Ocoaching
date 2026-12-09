import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/text_button_custom.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/screen/appointment_booked_screen/appointment_booked_screen_controller.dart';
import 'package:patient_flutter/screen/dashboard_screen/dashboard_screen.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

class AppointmentBookedScreen extends StatelessWidget {
  const AppointmentBookedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AppointmentBookedScreenController());
    return Scaffold(
      backgroundColor: ColorRes.white,
      body: Column(
        children: [
          Container(
            height: Get.height / 2.5,
            width: double.infinity,
            clipBehavior: Clip.antiAlias,
            decoration: const BoxDecoration(
              gradient: MyTextStyle.linearTopGradient,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(36)),
            ),
            child: SafeArea(
              bottom: false,
              child: Column(
                children: [
                  const Spacer(),
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0.6, end: 1),
                    duration: const Duration(milliseconds: 650),
                    curve: Curves.elasticOut,
                    builder: (context, v, child) =>
                        Transform.scale(scale: v, child: child),
                    child: Container(
                      height: Get.width / 3.6,
                      width: Get.width / 3.6,
                      decoration: BoxDecoration(
                        color: ColorRes.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: ColorRes.black.withValues(alpha: 0.25),
                            blurRadius: 30,
                            offset: const Offset(0, 12),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.check_rounded,
                        size: 54,
                        color: ColorRes.mediumGreen,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    S.current.appointmentBooked,
                    style: MyTextStyle.montserratExtraBold(
                      size: 21,
                      color: ColorRes.white,
                    ),
                  ),
                  const Spacer(),
                ],
              ),
            ),
          ),
          const Spacer(flex: 2),
          Text(
            S.current.appointmentID,
            style: MyTextStyle.montserratMedium(
              size: 14,
              color: ColorRes.battleshipGrey,
            ),
          ),
          const SizedBox(height: 5),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
            decoration: BoxDecoration(
              color: ColorRes.iceberg,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Text(
              '${controller.data?.appointmentNumber}'.toUpperCase(),
              style: MyTextStyle.montserratExtraBold(
                size: 18,
                color: ColorRes.crystalBlue,
              ).copyWith(letterSpacing: 1.5),
            ),
          ),
          const Spacer(flex: 2),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Text(
              S.current.yourAppointmentHasEtc,
              textAlign: TextAlign.center,
              style: MyTextStyle.montserratBold(
                size: 19,
                color: ColorRes.charcoalGrey,
              ),
            ),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Text(
              S.current.checkAppointmentsEtc,
              textAlign: TextAlign.center,
              style: MyTextStyle.montserratRegular(
                size: 14.5,
                color: ColorRes.battleshipGrey,
              ).copyWith(height: 1.5),
            ),
          ),
          const Spacer(flex: 5),
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: TextButtonCustom(
              onPressed: () {
                Get.offAll(() => const DashboardScreen());
              },
              title: S.current.myAppointments,
              titleColor: ColorRes.white,
              backgroundColor: ColorRes.crystalBlue,
            ),
          ),
        ],
      ),
    );
  }
}
