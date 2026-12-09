import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/screen/saved_doctor_screen/widget/doctor_card.dart';
import 'package:patient_flutter/screen/specialists_detail_screen/specialists_detail_screen_controller.dart';
import 'package:patient_flutter/screen/specialists_detail_screen/widget/specialists_filter_list.dart';
import 'package:patient_flutter/screen/specialists_detail_screen/widget/specialists_top_bar.dart';
import 'package:patient_flutter/utils/asset_res.dart';
import 'package:patient_flutter/utils/color_res.dart';

class SpecialistsDetailScreen extends StatelessWidget {
  const SpecialistsDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SpecialistsDetailScreenController());
    return Scaffold(
      backgroundColor: ColorRes.snowDrift,
      body: GetBuilder(
        init: controller,
        builder: (context) {
          return Column(
            children: [
              SpecialistsTopBar(
                title: controller.categories?.title ?? '',
                onTap: () => controller.onFilterTap(controller: controller),
                onCloseBtnTap: controller.onCloseTap,
              ),
              GetBuilder(
                init: controller,
                builder: (context) {
                  return SpecialistsFilterList(controller: controller);
                },
              ),
              Expanded(
                child: controller.doctorData.isEmpty
                    ? Center(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(24),
                          child: Image.asset(
                            AssetRes.noDoctorFound,
                            width: Get.width / 1.5,
                          ),
                        ),
                      )
                    : ListView.builder(
                        controller: controller.scrollController,
                        itemCount: controller.doctorData.length,
                        padding: const EdgeInsets.only(top: 10, bottom: 20),
                        itemBuilder: (context, index) {
                          return DoctorCard(
                            index: index,
                            isBookMarkVisible: false,
                            color: ColorRes.snowDrift,
                            onTap: () => controller.onDoctorCardTap(
                              controller.doctorData[index],
                            ),
                            doctors: controller.doctorData[index],
                            onBookMarkTap: (doctorId) {},
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
