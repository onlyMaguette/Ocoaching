import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/common_fun.dart';
import 'package:patient_flutter/common/custom_ui.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/model/chat/chat.dart';
import 'package:patient_flutter/model/user/registration.dart';
import 'package:patient_flutter/screen/message_chat_screen/message_chat_screen.dart';
import 'package:patient_flutter/utils/app_theme.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/const_res.dart';
import 'package:patient_flutter/utils/font_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

class MessageCard extends StatelessWidget {
  final Conversation? conversation;
  final RegistrationData? userData;
  final Function(Conversation? user) onLongPress;

  const MessageCard({
    super.key,
    required this.conversation,
    this.userData,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final unread = (conversation?.user?.msgCount ?? 0) != 0;
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5),
      clipBehavior: Clip.antiAlias,
      decoration: AppDecor.card(radius: 20),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            Get.to(
              () => MessageChatScreen(
                userData: userData,
                conversation: conversation,
              ),
            );
          },
          onLongPress: () => onLongPress(conversation),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                ClipOval(
                  child: CachedNetworkImage(
                    imageUrl:
                        '${ConstRes.itemBaseURL}${conversation?.user?.image}',
                    height: 56,
                    width: 56,
                    fit: BoxFit.cover,
                    errorWidget: (context, url, error) {
                      return CustomUi.doctorPlaceHolder(
                        height: 56,
                        gender: conversation?.user?.gender == S.current.male
                            ? 1
                            : 0,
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
                        conversation?.user?.username ?? S.current.unKnown,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: MyTextStyle.montserratBold(
                          size: 15,
                          color: ColorRes.charcoalGrey,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        conversation?.lastMsg ?? '',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: unread
                            ? MyTextStyle.montserratSemiBold(
                                size: 13.5,
                                color: ColorRes.charcoalGrey,
                              )
                            : MyTextStyle.montserratRegular(
                                size: 13.5,
                                color: ColorRes.battleshipGrey,
                              ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      CommonFun.timeAgo(
                        DateTime.fromMillisecondsSinceEpoch(
                          int.parse(conversation?.time ?? ''),
                        ),
                      ),
                      style: MyTextStyle.montserratMedium(
                        size: 11.5,
                        color: unread
                            ? ColorRes.havelockBlue
                            : ColorRes.silverChalice,
                      ),
                    ),
                    const SizedBox(height: 5),
                    conversation?.user?.msgCount == 0
                        ? const SizedBox(height: 22, width: 22)
                        : Container(
                            height: 22,
                            constraints: const BoxConstraints(minWidth: 22),
                            padding: const EdgeInsets.symmetric(horizontal: 6),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: ColorRes.havelockBlue,
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              conversation?.user?.msgCount?.toString() ?? '0',
                              style: const TextStyle(
                                fontFamily: FontRes.bold,
                                fontSize: 11,
                                color: ColorRes.white,
                              ),
                            ),
                          ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
