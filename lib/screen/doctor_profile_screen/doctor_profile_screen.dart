import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/brand_mark.dart';
import 'package:patient_flutter/common/custom_ui.dart';
import 'package:patient_flutter/common/pressable.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/screen/doctor_profile_screen/doctor_profile_screen_controller.dart';
import 'package:patient_flutter/screen/doctor_profile_screen/widget/award_page.dart';
import 'package:patient_flutter/screen/doctor_profile_screen/widget/detail_page.dart';
import 'package:patient_flutter/screen/doctor_profile_screen/widget/doctor_profile_card.dart';
import 'package:patient_flutter/screen/doctor_profile_screen/widget/education_page.dart';
import 'package:patient_flutter/screen/doctor_profile_screen/widget/experience_page.dart';
import 'package:patient_flutter/screen/doctor_profile_screen/widget/list_of_category.dart';
import 'package:patient_flutter/screen/doctor_profile_screen/widget/review_page.dart';
import 'package:patient_flutter/screen/select_date_time_screen/select_date_time_screen.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/const_res.dart';
import 'package:patient_flutter/utils/extention.dart';
import 'package:patient_flutter/utils/font_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';
import 'package:patient_flutter/utils/update_res.dart';

class DoctorProfileScreen extends StatelessWidget {
  const DoctorProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DoctorProfileScreenController());
    return Scaffold(
      backgroundColor: ColorRes.snowDrift,
      body: CustomScrollView(
        controller: controller.scrollController,
        physics: const BouncingScrollPhysics(),
        slivers: [
          GetBuilder(
            init: controller,
            builder: (controller) {
              var temp = (controller.currentExtent * 0.233333);
              var size = temp < 35.0 ? 35.0 : temp;
              var o = (-1 * (size - 70)) * 0.02857143;
              var opacity = 1 - (o > 1.0 ? 1.0 : o);
              return SliverAppBar(
                pinned: true,
                backgroundColor: ColorRes.snowDrift,
                surfaceTintColor: Colors.transparent,
                expandedHeight: controller.maxExtent,
                collapsedHeight: 60,
                stretch: true,
                shadowColor: Colors.transparent,
                leadingWidth: 0,
                automaticallyImplyLeading: false,
                flexibleSpace: FlexibleSpaceBar(
                  expandedTitleScale: 1,
                  titlePadding: const EdgeInsets.all(0),
                  collapseMode: CollapseMode.pin,
                  title: Stack(
                    children: [
                      Stack(
                        alignment: Alignment.bottomLeft,
                        children: [
                          Container(
                            decoration: const BoxDecoration(
                              color: ColorRes.snowDrift,
                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(26),
                              ),
                            ),
                            padding: EdgeInsets.only(
                              bottom: 10,
                              left:
                                  Directionality.of(context) ==
                                      TextDirection.rtl
                                  ? 0.0
                                  : opacity > .8
                                  ? 20
                                  : (1 - opacity) * 60,
                              right:
                                  Directionality.of(context) !=
                                      TextDirection.rtl
                                  ? 0.0
                                  : opacity > .8
                                  ? 20
                                  : (1 - opacity) * 60,
                              top: 14,
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    controller.doctorData?.name ??
                                        S.current.unKnown,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontFamily: FontRes.extraBold,
                                      color: ColorRes.charcoalGrey,
                                      fontSize: 21,
                                      letterSpacing: -0.3,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Visibility(
                                  visible:
                                      controller.doctorData?.rating == null ||
                                          controller.doctorData?.rating == 0.0
                                      ? false
                                      : true,
                                  child: Opacity(
                                    opacity: opacity,
                                    child: Container(
                                      height: 32,
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 16,
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                      ),
                                      decoration: BoxDecoration(
                                        color: ColorRes.star.withValues(
                                          alpha: 0.16,
                                        ),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          const Icon(
                                            Icons.star_rounded,
                                            size: 17,
                                            color: ColorRes.star,
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            '${controller.doctorData?.rating?.toStringAsFixed(1).toString().replaceAll('0.0', '0') ?? 0}',
                                            style: const TextStyle(
                                              color: ColorRes.charcoalGrey,
                                              fontSize: 14,
                                              fontFamily: FontRes.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Column(),
                        ],
                      ),
                      SafeArea(
                        bottom: false,
                        child: Align(
                          alignment:
                              Directionality.of(context) == TextDirection.rtl
                              ? Alignment.topRight
                              : Alignment.topLeft,
                          child: Padding(
                            padding: const EdgeInsets.only(
                              right: 16,
                              left: 16,
                              top: 10,
                            ),
                            child: _CircleAction(
                              onTap: () {
                                Get.back(result: controller.isBackFavDoc);
                              },
                              child: const Icon(
                                Icons.arrow_back_ios_new_rounded,
                                size: 17,
                                color: ColorRes.charcoalGrey,
                              ),
                            ),
                          ),
                        ),
                      ),
                      SafeArea(
                        bottom: false,
                        child: Align(
                          alignment:
                              Directionality.of(context) == TextDirection.rtl
                              ? Alignment.topLeft
                              : Alignment.topRight,
                          child: Padding(
                            padding: const EdgeInsets.only(
                              right: 16,
                              left: 16,
                              top: 10,
                            ),
                            child: GetBuilder(
                              init: controller,
                              builder: (context) {
                                return _CircleAction(
                                  onTap: controller.updateProfileApiCall,
                                  child: AnimatedSwitcher(
                                    duration: const Duration(milliseconds: 220),
                                    transitionBuilder: (c, a) =>
                                        ScaleTransition(scale: a, child: c),
                                    child: Icon(
                                      controller.isFavouriteId
                                          ? Icons.bookmark_rounded
                                          : Icons.bookmark_border_rounded,
                                      key: ValueKey(controller.isFavouriteId),
                                      color: controller.isFavouriteId
                                          ? ColorRes.havelockBlue
                                          : ColorRes.charcoalGrey,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  stretchModes: const [StretchMode.zoomBackground],
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      const DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: MyTextStyle.linearTopGradient,
                        ),
                      ),
                      const BrandRingsBackground(),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 56, top: 24),
                        child: Center(
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: ColorRes.white.withValues(alpha: 0.18),
                              boxShadow: [
                                BoxShadow(
                                  color: ColorRes.black.withValues(alpha: 0.25),
                                  blurRadius: 30,
                                  offset: const Offset(0, 12),
                                ),
                              ],
                            ),
                            child: ClipOval(
                              child: controller.doctorData?.image != null
                                  ? CachedNetworkImage(
                                      imageUrl:
                                          '${ConstRes.itemBaseURL}${controller.doctorData?.image}',
                                      width: 116,
                                      height: 116,
                                      fit: BoxFit.cover,
                                      errorWidget:
                                          (context, error, stackTrace) {
                                            return CustomUi.doctorPlaceHolder(
                                              gender:
                                                  controller.doctorData?.gender,
                                              height: 116,
                                              radius: 58,
                                            );
                                          },
                                    )
                                  : CustomUi.doctorPlaceHolder(
                                      gender: controller.doctorData?.gender,
                                      height: 116,
                                      radius: 58,
                                    ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          SliverToBoxAdapter(
            child: GetBuilder(
              init: controller,
              builder: (context) {
                return controller.isLoading
                    ? CustomUi.loaderWidget()
                    : Column(
                        children: [
                          Column(
                            children: [
                              DoctorProfileCard(data: controller.doctorData),
                              const SizedBox(height: 10),
                              ListOfCategory(
                                categories: controller.list,
                                onCategoryChange: controller.onCategoryChange,
                                selectedCategoryIndex:
                                    controller.selectedCategoryIndex,
                              ),
                              const SizedBox(height: 10),
                              controller.selectedCategoryIndex == 0
                                  ? DetailPage(controller: controller)
                                  : controller.selectedCategoryIndex == 1
                                  ? ReviewPage(controller: controller)
                                  : controller.selectedCategoryIndex == 2
                                  ? EducationPage(controller: controller)
                                  : controller.selectedCategoryIndex == 3
                                  ? ExperiencePage(controller: controller)
                                  : AwardPage(controller: controller),
                            ],
                          ),
                        ],
                      );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: ColorRes.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(26)),
          boxShadow: [
            BoxShadow(
              color: ColorRes.crystalBlue.withValues(alpha: 0.08),
              blurRadius: 24,
              offset: const Offset(0, -6),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SafeArea(
          top: false,
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 14),
            child: Row(
              children: [
                Visibility(
                  visible:
                      controller.doctorData?.mobileNumber != null ||
                      controller.doctorData!.mobileNumber!.isNotEmpty,
                  child: Padding(
                    padding: const EdgeInsetsDirectional.only(end: 10),
                    child: _SquareAction(
                      onTap: controller.onCallBtnTap,
                      child: const Icon(
                        Icons.call_rounded,
                        color: ColorRes.crystalBlue,
                        size: 22,
                      ),
                    ),
                  ),
                ),
                _SquareAction(
                  onTap: controller.onChatBtnTap,
                  child: const Icon(
                    Icons.chat_bubble_outline_rounded,
                    size: 22,
                    color: ColorRes.crystalBlue,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Pressable(
                    haptic: true,
                    onTap: () {
                      Get.to(
                        () => const SelectDateTimeScreen(addAppointment: 0),
                        arguments: [controller.doctorData, null],
                      );
                    },
                    child: Container(
                      height: 56,
                      decoration: BoxDecoration(
                        gradient: MyTextStyle.linearTopGradient,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: ColorRes.crystalBlue.withValues(alpha: 0.25),
                            blurRadius: 16,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      alignment: Alignment.center,
                      child: GetBuilder(
                        init: controller,
                        builder: (context) {
                          return FittedBox(
                            fit: BoxFit.scaleDown,
                            child: RichText(
                              text: TextSpan(
                                text: '${S.current.bookNow}  ·  ',
                                style: MyTextStyle.montserratSemiBold(
                                  color: ColorRes.white.withValues(alpha: 0.85),
                                  size: 15,
                                ),
                                children: [
                                  TextSpan(
                                    text:
                                        '$dollar${(controller.doctorData?.consultationFee ?? 0).numFormat}',
                                    style: MyTextStyle.montserratExtraBold(
                                      color: ColorRes.white,
                                      size: 16,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CircleAction extends StatelessWidget {
  final VoidCallback onTap;
  final Widget child;

  const _CircleAction({required this.onTap, required this.child});

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      scale: 0.9,
      child: Container(
        height: 42,
        width: 42,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: ColorRes.white.withValues(alpha: 0.95),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: ColorRes.black.withValues(alpha: 0.12),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: child,
      ),
    );
  }
}

class _SquareAction extends StatelessWidget {
  final VoidCallback onTap;
  final Widget child;

  const _SquareAction({required this.onTap, required this.child});

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      scale: 0.92,
      child: Container(
        height: 56,
        width: 56,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: ColorRes.iceberg,
          borderRadius: BorderRadius.circular(16),
        ),
        child: child,
      ),
    );
  }
}
