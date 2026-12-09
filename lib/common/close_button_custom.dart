import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/pressable.dart';
import 'package:patient_flutter/utils/color_res.dart';

class CloseButtonCustom extends StatelessWidget {
  const CloseButtonCustom({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: MaterialLocalizations.of(context).closeButtonTooltip,
      child: Pressable(
        onTap: () {
          Get.back();
        },
        scale: 0.9,
        child: Container(
          height: 38,
          width: 38,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: ColorRes.whiteSmoke,
          ),
          child: const Icon(
            Icons.close_rounded,
            color: ColorRes.charcoalGrey,
            size: 19,
          ),
        ),
      ),
    );
  }
}

/// Poignée visuelle en haut des feuilles modales.
class SheetHandle extends StatelessWidget {
  const SheetHandle({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        height: 5,
        width: 44,
        margin: const EdgeInsets.only(bottom: 14),
        decoration: BoxDecoration(
          color: ColorRes.lightGrey,
          borderRadius: BorderRadius.circular(14),
        ),
      ),
    );
  }
}
