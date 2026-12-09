import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/dashboard_top_bar_title.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/screen/message_screen/message_screen_controller.dart';
import 'package:patient_flutter/screen/message_screen/widget/message_card.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

class MessageScreen extends StatelessWidget {
  const MessageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MessageScreenController());
    return Column(
      children: [
        DashboardTopBarTitle(title: S.current.messages),
        GetBuilder(
          init: controller,
          builder: (c) {
            // Vérifier si la liste des messages est vide
            if (controller.userList.isEmpty) {
              return Expanded(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        height: 76,
                        width: 76,
                        decoration: const BoxDecoration(
                          color: ColorRes.iceberg,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.chat_bubble_outline_rounded,
                          size: 34,
                          color: ColorRes.tuftsBlue100,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        S.current.noMessage,
                        textAlign: TextAlign.center,
                        style: MyTextStyle.montserratSemiBold(
                          size: 15,
                          color: ColorRes.davyGrey,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            } else {
              return Expanded(
                child: ListView.builder(
                  itemCount: controller.userList.length,
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
                  itemBuilder: (context, index) {
                    return MessageCard(
                      conversation: controller.userList[index],
                      userData: controller.userData,
                      onLongPress: controller.onLongPress,
                    );
                  },
                ),
              );
            }
          },
        ),
      ],
    );
  }
}
