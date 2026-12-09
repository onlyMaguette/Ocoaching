import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/custom_ui.dart';
import 'package:patient_flutter/common/pressable.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/model/appointment/fetch_appointment.dart';
import 'package:patient_flutter/screen/appointment_screen/appointment_screen_controller.dart';
import 'package:patient_flutter/screen/appointment_screen/widget/appointment_card.dart';

class Appointments extends StatelessWidget {
  final AppointmentScreenController controller;

  const Appointments({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: controller,
      builder: (controller) {
        return Expanded(
          child: controller.isLoading
              ? CustomUi.loaderWidget()
              : controller.appointmentData == null ||
                    controller.appointmentData!.isEmpty
              ? CustomUi.noData(
                  title: S.current.noAppointmentsAvailable,
                  icon: Icons.event_busy_outlined,
                )
              : ListView.builder(
                  itemCount: controller.appointmentData?.length ?? 0,
                  padding: const EdgeInsets.only(top: 4, bottom: 12),
                  itemBuilder: (context, index) {
                    AppointmentData? data = controller.appointmentData?[index];
                    return Pressable(
                      onTap: () => controller.onAppointmentCardTap(data),
                      child: AppointmentCard(appointmentData: data),
                    );
                  },
                ),
        );
      },
    );
  }
}
