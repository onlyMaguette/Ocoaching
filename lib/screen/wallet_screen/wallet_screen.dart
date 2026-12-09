import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:patient_flutter/common/brand_mark.dart';
import 'package:patient_flutter/common/custom_ui.dart';
import 'package:patient_flutter/common/pressable.dart';
import 'package:patient_flutter/common/top_bar_area.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/model/wallet/wallet_statement.dart';
import 'package:patient_flutter/screen/wallet_screen/wallet_screen_controller.dart';
import 'package:patient_flutter/utils/app_theme.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/extention.dart';
import 'package:patient_flutter/utils/my_text_style.dart';
import 'package:patient_flutter/utils/update_res.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(WalletScreenController());
    return Scaffold(
      backgroundColor: ColorRes.snowDrift,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TopBarArea(title: S.current.wallet),
          Container(
            margin: const EdgeInsets.fromLTRB(20, 18, 20, 6),
            padding: const EdgeInsets.all(20),
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(26),
              gradient: MyTextStyle.linearTopGradient,
              boxShadow: AppDecor.strongShadow,
            ),
            child: Stack(
              children: [
                const Positioned(
                  right: -30,
                  top: -40,
                  child: Opacity(opacity: 0.08, child: BrandMark(size: 150)),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      S.current.wallet,
                      style: MyTextStyle.montserratMedium(
                        size: 13.5,
                        color: ColorRes.white.withValues(alpha: 0.7),
                      ),
                    ),
                    const SizedBox(height: 6),
                    GetBuilder(
                      init: controller,
                      builder: (context) {
                        return Text(
                          NumberFormat.compactCurrency(
                            decimalDigits: 0,
                            name: inr,
                            symbol: dollar,
                          ).format(controller.userData?.wallet ?? 0),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: MyTextStyle.montserratExtraBold(
                            size: 32,
                            color: ColorRes.white,
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: _walletAction(
                            icon: Icons.add_rounded,
                            title: S.current.add,
                            primary: true,
                            onTap: controller.onAddBtnClick,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _walletAction(
                            icon: Icons.north_east_rounded,
                            title: S.current.withdraw,
                            onTap: () =>
                                controller.onWithdrawTap(controller.userData),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 6),
            child: Text(
              S.current.statement,
              style: MyTextStyle.montserratBold(
                size: 17,
                color: ColorRes.charcoalGrey,
              ),
            ),
          ),
          _statements(controller),
        ],
      ),
    );
  }

  Widget _walletAction({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool primary = false,
  }) {
    return Pressable(
      onTap: onTap,
      child: Container(
        height: 46,
        decoration: BoxDecoration(
          color: primary
              ? ColorRes.white
              : ColorRes.white.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(14),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 18,
              color: primary ? ColorRes.crystalBlue : ColorRes.white,
            ),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: MyTextStyle.montserratSemiBold(
                  size: 14,
                  color: primary ? ColorRes.crystalBlue : ColorRes.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statements(WalletScreenController controller) {
    return Expanded(
      child: SafeArea(
        top: false,
        child: GetBuilder(
          init: controller,
          builder: (context) {
            return controller.isLoading
                ? CustomUi.loaderWidget()
                : controller.walletData == null ||
                      controller.walletData!.isEmpty
                ? CustomUi.noData(
                    title: S.current.noDataAvailable,
                    icon: Icons.receipt_long_outlined,
                  )
                : ListView.builder(
                    controller: controller.statementController,
                    itemCount: controller.walletData?.length ?? 0,
                    padding: const EdgeInsets.only(top: 6, bottom: 16),
                    itemBuilder: (context, index) {
                      WalletStatementData? data = controller.walletData?[index];
                      return Container(
                        padding: const EdgeInsets.all(14),
                        margin: const EdgeInsets.symmetric(
                          vertical: 5,
                          horizontal: 20,
                        ),
                        decoration: AppDecor.card(radius: 18),
                        child: Row(
                          children: [
                            Container(
                              height: 40,
                              width: 40,
                              decoration: BoxDecoration(
                                color:
                                    (data?.crOrDr == 1
                                            ? ColorRes.mediumGreen
                                            : ColorRes.bittersweet)
                                        .withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(13),
                              ),
                              child: Icon(
                                data?.crOrDr == 1
                                    ? Icons.south_west_rounded
                                    : Icons.north_east_rounded,
                                size: 19,
                                color: data?.crOrDr == 1
                                    ? ColorRes.mediumGreen
                                    : ColorRes.bittersweet,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      SizedBox(
                                        width: Get.width / 2.7,
                                        child: Text(
                                          "${data?.transactionId ?? ''} -",
                                          style: MyTextStyle.montserratSemiBold(
                                            color: ColorRes.smokeyGrey,
                                            size: 13,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Text(
                                        (data?.type == 0
                                                ? S.current.deposit
                                                : data?.type == 1
                                                ? S.current.purchase
                                                : data?.type == 2
                                                ? S.current.withdraw
                                                : S.current.refund)
                                            .toUpperCase(),
                                        style: MyTextStyle.montserratSemiBold(
                                          color: data?.crOrDr == 1
                                              ? ColorRes.mediumGreen
                                              : ColorRes.bittersweet,
                                          size: 13,
                                        ).copyWith(letterSpacing: 0.5),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    (data?.createdAt ?? createdDate).dateParse(
                                      eeeDdMmmYyyyHhMmA,
                                    ),
                                    style: MyTextStyle.montserratRegular(
                                      size: 12,
                                      color: ColorRes.smokeyGrey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              NumberFormat.compactCurrency(
                                decimalDigits: 2,
                                name: inr,
                                symbol: dollar,
                              ).format(data?.amount ?? 0),
                              style: MyTextStyle.montserratBold(
                                size: 15.5,
                                color: data?.crOrDr == 1
                                    ? ColorRes.irishGreen
                                    : ColorRes.charcoalGrey,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
          },
        ),
      ),
    );
  }
}
