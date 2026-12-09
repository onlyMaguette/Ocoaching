import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/common_fun.dart';
import 'package:patient_flutter/common/custom_ui.dart';
import 'package:patient_flutter/common/dashboard_top_bar_title.dart';
import 'package:patient_flutter/common/pressable.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/screen/appointments_profile_screen/appointments_profile_screen.dart';
import 'package:patient_flutter/screen/help_and_faq_screen/help_and_faq_screen.dart';
import 'package:patient_flutter/screen/languages_screen/languages_screen.dart';
import 'package:patient_flutter/screen/manage_patient_screen/manage_patient_screen.dart';
import 'package:patient_flutter/screen/notification_screen/notification_screen.dart';
import 'package:patient_flutter/screen/prescription_screen/prescription_screen.dart';
import 'package:patient_flutter/screen/profile_screen/profile_screen_controller.dart';
import 'package:patient_flutter/screen/profile_screen/widget/delete_account_sheet.dart';
import 'package:patient_flutter/screen/profile_screen/widget/profile_card.dart';
import 'package:patient_flutter/screen/profile_screen/widget/switch_card.dart';
import 'package:patient_flutter/screen/saved_doctor_screen/saved_doctor_screen.dart';
import 'package:patient_flutter/screen/wallet_screen/wallet_screen.dart';
import 'package:patient_flutter/screen/withdraw_history_screen/withdraw_history_screen.dart';
import 'package:patient_flutter/utils/app_theme.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/const_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';
import 'package:patient_flutter/utils/update_res.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileScreenController());
    return Column(
      children: [
        GetBuilder(
          init: controller,
          builder: (context) {
            return DashboardTopBarTitle(title: S.current.profile);
          },
        ),
        Expanded(
          child: Scrollbar(
            // Ajout de Scrollbar ici
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(top: 4),
              child: Column(
                children: [
                  Container(
                    margin: const EdgeInsets.fromLTRB(20, 6, 20, 16),
                    padding: const EdgeInsets.all(16),
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      gradient: MyTextStyle.linearTopGradient,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: AppDecor.strongShadow,
                    ),
                    child: GetBuilder(
                      id: kProfileUpdate,
                      init: controller,
                      builder: (context) {
                        return Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(3),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(24),
                                border: Border.all(
                                  color: ColorRes.white.withValues(alpha: 0.35),
                                  width: 1.5,
                                ),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(20),
                                child: controller.userData?.profileImage != null
                                    ? CachedNetworkImage(
                                        imageUrl:
                                            '${ConstRes.itemBaseURL}${controller.userData?.profileImage}',
                                        height: 78,
                                        width: 78,
                                        fit: BoxFit.cover,
                                        errorWidget:
                                            (context, error, stackTrace) {
                                              return CustomUi.userPlaceHolder(
                                                gender:
                                                    controller
                                                        .userData
                                                        ?.gender ??
                                                    0,
                                                height: 78,
                                              );
                                            },
                                      )
                                    : CustomUi.userPlaceHolder(
                                        gender:
                                            controller.userData?.gender ?? 0,
                                        height: 78,
                                      ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    controller.userData?.fullname ??
                                        S.current.unKnown,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: MyTextStyle.montserratExtraBold(
                                      size: 19,
                                      color: ColorRes.white,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    controller.userData?.identity ?? '',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: MyTextStyle.montserratRegular(
                                      size: 13.5,
                                      color: ColorRes.white.withValues(
                                        alpha: 0.7,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Pressable(
                                    onTap: controller.onEditProfileNavigate,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 14,
                                        vertical: 8,
                                      ),
                                      decoration: BoxDecoration(
                                        color: ColorRes.white,
                                        borderRadius: BorderRadius.circular(30),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          const Icon(
                                            Icons.edit_rounded,
                                            size: 14,
                                            color: ColorRes.crystalBlue,
                                          ),
                                          const SizedBox(width: 6),
                                          Text(
                                            S.current.editDetails,
                                            style:
                                                MyTextStyle.montserratSemiBold(
                                                  size: 12.5,
                                                  color: ColorRes.crystalBlue,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                  GetBuilder(
                    id: kNotificationUpdate,
                    init: controller,
                    builder: (controller) {
                      return SwitchCard(
                        title: S.current.pushNotification,
                        title2: S.current.keepItOnIfYou,
                        alignment: controller.isNotification
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        enable: controller.isNotification,
                        onTap: controller.onNotificationTap,
                        onNotificationTap: () {
                          Get.to(() => const NotificationScreen());
                        },
                      );
                    },
                  ),
                  GetBuilder(
                    init: controller,
                    builder: (context) {
                      return Column(
                        children: [
                          ProfileGroup(
                            children: [
                              ProfileCard(
                                title: S.current.savedDoctors,
                                icon: Icons.favorite_border_rounded,
                                onTap: () {
                                  Get.to(() => const SavedDoctorScreen());
                                },
                              ),
                              ProfileCard(
                                title: S.current.wallet,
                                icon: Icons.account_balance_wallet_outlined,
                                onTap: () {
                                  Get.to(() => const WalletScreen());
                                },
                              ),
                              ProfileCard(
                                title: S.current.withdrawRequests,
                                icon: Icons.payments_outlined,
                                onTap: () {
                                  Get.to(() => const WithdrawHistoryScreen());
                                },
                              ),
                              ProfileCard(
                                title: S.current.appointments,
                                icon: Icons.event_note_outlined,
                                onTap: () {
                                  Get.to(
                                    () => const AppointmentsProfileScreen(),
                                  );
                                },
                              ),
                              ProfileCard(
                                title: S.current.managePatients,
                                icon: Icons.people_outline_rounded,
                                onTap: () {
                                  Get.to(() => const ManagePatientScreen());
                                },
                              ),
                              ProfileCard(
                                title: S.current.prescriptions,
                                icon: Icons.description_outlined,
                                onTap: () {
                                  Get.to(() => const PrescriptionScreen());
                                },
                              ),
                            ],
                          ),
                          ProfileGroup(
                            children: [
                              ProfileCard(
                                title: S.current.languages.capitalize ?? '',
                                icon: Icons.translate_rounded,
                                onTap: () {
                                  Get.to(() => const LanguagesScreen());
                                },
                              ),
                              ProfileCard(
                                title: S.current.termsOfUse,
                                icon: Icons.gavel_rounded,
                                onTap: () async {
                                  CommonFun.loadUrl(url: ConstRes.termsOfUse);
                                },
                              ),
                              ProfileCard(
                                title: S.current.privacyPolicy,
                                icon: Icons.privacy_tip_outlined,
                                onTap: () async {
                                  CommonFun.loadUrl(
                                    url: ConstRes.privacyPolicy,
                                  );
                                },
                              ),
                              ProfileCard(
                                title: S.current.helpAndFAQ,
                                icon: Icons.help_outline_rounded,
                                onTap: () {
                                  Get.to(() => const HelpAndFaqScreen());
                                },
                              ),
                            ],
                          ),
                          ProfileGroup(
                            children: [
                              ProfileCard(
                                title: S.current.logout,
                                icon: Icons.logout_rounded,
                                cardColor: ColorRes.mangoOrange.withValues(
                                  alpha: 0.12,
                                ),
                                textColor: ColorRes.mangoOrange,
                                onTap: () {
                                  Get.bottomSheet(
                                    DeleteAccountSheet(
                                      onDeleteContinueTap:
                                          controller.onLogoutTap,
                                      title: S.current.logout,
                                      description:
                                          S.current.doYouReallyWantToLogoutEtc,
                                    ),
                                    isScrollControlled: true,
                                  );
                                },
                              ),
                              ProfileCard(
                                title: S.current.deleteMyAccount,
                                icon: Icons.delete_outline_rounded,
                                cardColor: ColorRes.bittersweet.withValues(
                                  alpha: 0.12,
                                ),
                                textColor: ColorRes.bittersweet,
                                onTap: () {
                                  Get.bottomSheet(
                                    DeleteAccountSheet(
                                      onDeleteContinueTap:
                                          controller.onDeleteContinueTap,
                                      title: S.current.deleteMyAccount,
                                      description:
                                          S.current.doYouReallyWantToEtc,
                                    ),
                                    isScrollControlled: true,
                                  );
                                },
                              ),
                            ],
                          ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
