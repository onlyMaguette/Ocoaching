import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';
import 'package:patient_flutter/utils/update_res.dart';

class CustomUi {
  static void snackBar({
    String? message,
    bool positive = false,
    required IconData iconData,
  }) {
    if (!Get.isSnackbarOpen) {
      final accent = positive ? ColorRes.mediumGreen : ColorRes.lightRed;
      Get.rawSnackbar(
        messageText: Text(
          message ?? '',
          style: MyTextStyle.montserratMedium(color: ColorRes.white, size: 14),
        ),
        snackPosition: SnackPosition.BOTTOM,
        borderRadius: 16,
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        padding: const EdgeInsets.fromLTRB(14, 14, 18, 14),
        icon: Container(
          margin: const EdgeInsets.only(left: 12),
          height: 34,
          width: 34,
          decoration: BoxDecoration(
            color: accent.withValues(alpha: 0.18),
            shape: BoxShape.circle,
          ),
          child: Icon(iconData, color: accent, size: 20),
        ),
        shouldIconPulse: false,
        backgroundColor: ColorRes.crystalBlue,
        boxShadows: [
          BoxShadow(
            color: ColorRes.crystalBlue.withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
        animationDuration: const Duration(milliseconds: 350),
        forwardAnimationCurve: Curves.easeOutCubic,
        reverseAnimationCurve: Curves.easeInCubic,
      );
    }
  }

  static void infoSnackBar(String msg) {
    snackBar(message: msg, iconData: Icons.info_rounded, positive: false);
  }

  static Future<void> loader() {
    return showDialog(
      context: Get.context!,
      // barrierDismissible: false,
      barrierColor: ColorRes.crystalBlue.withValues(alpha: 0.35),
      builder: (context) {
        return Center(
          child: Container(
            height: 76,
            width: 76,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: ColorRes.white,
              borderRadius: BorderRadius.circular(22),
            ),
            child: const CircularProgressIndicator(
              color: ColorRes.crystalBlue,
              strokeWidth: 2.6,
              strokeCap: StrokeCap.round,
            ),
          ),
        );
      },
    );
  }

  static Widget loaderWidget() {
    return const Center(
      child: SizedBox(
        height: 30,
        width: 30,
        child: CircularProgressIndicator(
          color: ColorRes.crystalBlue,
          strokeWidth: 2.6,
          strokeCap: StrokeCap.round,
        ),
      ),
    );
  }

  static Widget userPlaceHolder({int gender = 0, double height = 100}) {
    return _avatarPlaceholder(height: height, radius: height * 0.3);
  }

  /// Avatar par défaut vectoriel (aucune photo ni silhouette décorative).
  static Widget _avatarPlaceholder({
    required double height,
    required double radius,
  }) {
    return Container(
      height: height,
      width: height,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [ColorRes.iceberg, Color(0xffD9E0FB)],
        ),
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Icon(
        Icons.person_rounded,
        size: height * 0.52,
        color: ColorRes.tuftsBlue100.withValues(alpha: 0.45),
      ),
    );
  }

  static Widget ratingIndicator({
    required double rating,
    required double ratingSize,
  }) {
    return RatingBarIndicator(
      itemCount: 5,
      itemSize: ratingSize,
      rating: rating,
      itemBuilder: (context, index) {
        return Icon(
          Icons.star_rate_rounded,
          color: ColorRes.star,
          size: ratingSize,
        );
      },
    );
  }

  static Widget doctorPlaceHolder({
    int? gender = 0,
    double height = 100,
    double radius = 10,
  }) {
    return _avatarPlaceholder(height: height, radius: radius);
  }

  static String convert24HoursInto12Hours(String? value) {
    DateTime dateTime = DateTime(
      DateTime.now().year,
      1,
      1,
      int.parse(value?.substring(0, 2) ?? '0'),
      int.parse(value?.substring(2, 4) ?? '0'),
    );
    return DateFormat(hhMmA, 'en').format(dateTime);
  }

  static String dateFormat(String? date) {
    DateTime parseDate = DateFormat(yyyyMMDd, 'en').parse(date ?? '');
    var inputDate = DateTime.parse(parseDate.toString());
    var outputFormat = DateFormat(ddMMMYyyy, 'en');
    String outputDate = outputFormat.format(inputDate);
    return outputDate;
  }

  static Widget noData({
    String? title,
    bool compact = false,
    IconData icon = Icons.inbox_outlined,
  }) {
    if (compact) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
        child: Text(
          title ?? S.current.noData,
          style: MyTextStyle.montserratMedium(
            color: ColorRes.battleshipGrey,
            size: 14,
          ),
        ),
      );
    }
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 84,
              width: 84,
              decoration: BoxDecoration(
                color: ColorRes.iceberg,
                shape: BoxShape.circle,
                border: Border.all(
                  color: ColorRes.iceberg.withValues(alpha: 0.5),
                  width: 10,
                  strokeAlign: BorderSide.strokeAlignOutside,
                ),
              ),
              child: Icon(icon, size: 32, color: ColorRes.tuftsBlue100),
            ),
            const SizedBox(height: 14),
            Text(
              title ?? S.current.noData,
              textAlign: TextAlign.center,
              style: MyTextStyle.montserratSemiBold(
                color: ColorRes.davyGrey,
                size: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
