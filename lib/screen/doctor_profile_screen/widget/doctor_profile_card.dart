import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/model/doctor/fetch_doctor.dart';
import 'package:patient_flutter/utils/app_theme.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/font_res.dart';

class DoctorProfileCard extends StatelessWidget {
  final Doctor? data;

  const DoctorProfileCard({super.key, this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 4, 16, 0),
      padding: const EdgeInsets.only(top: 16),
      decoration: AppDecor.card(radius: 22),
      child: Column(children: [_profileCard()]),
    );
  }

  Widget _profileCard() {
    return Container(
      margin: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 32,
                width: 32,
                decoration: BoxDecoration(
                  color: ColorRes.iceberg,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.workspace_premium_outlined,
                  size: 18,
                  color: ColorRes.crystalBlue,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    data?.designation ?? '',
                    style: const TextStyle(
                      color: ColorRes.crystalBlue,
                      fontFamily: FontRes.semiBold,
                      fontSize: 15,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            data?.degrees ?? '',
            style: const TextStyle(
              fontSize: 13.5,
              height: 1.45,
              color: ColorRes.battleshipGrey,
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(color: ColorRes.aquaHaze),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.location_on_outlined,
                size: 21,
                color: ColorRes.havelockBlue,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  data?.coachLocation ?? '',
                  style: const TextStyle(
                    fontSize: 14,
                    color: ColorRes.battleshipGrey,
                    overflow: TextOverflow.ellipsis,
                  ),
                  maxLines: 2,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              _portfolioCard(
                title1: "${data?.experienceYear ?? 0}",
                title2: S.current.years,
                category: S.current.experience,
              ),
              const SizedBox(width: 10),
              _portfolioCard(
                title1: NumberFormat.compactCurrency(
                  decimalDigits: 0,
                  name: '',
                ).format(data?.totalPatientsCured ?? 0),
                title2: "",
                category: S.current.happyPatients,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _portfolioCard({
    required String title1,
    required String title2,
    required String category,
  }) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 2),
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: ColorRes.iceberg.withValues(alpha: 0.6),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RichText(
              text: TextSpan(
                text: title1,
                style: const TextStyle(
                  color: ColorRes.charcoalGrey,
                  fontFamily: FontRes.bold,
                  fontSize: 20,
                ),
                children: [
                  TextSpan(
                    text: " $title2",
                    style: const TextStyle(
                      color: ColorRes.charcoalGrey,
                      fontSize: 13,
                      fontFamily: FontRes.regular,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 5),
            Text(
              category.toUpperCase(),
              style: const TextStyle(
                color: ColorRes.tuftsBlue,
                fontSize: 11,
                fontFamily: FontRes.semiBold,
                overflow: TextOverflow.ellipsis,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
