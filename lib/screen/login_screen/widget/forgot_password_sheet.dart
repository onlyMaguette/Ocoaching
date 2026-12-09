import 'package:flutter/material.dart';
import 'package:patient_flutter/common/close_button_custom.dart';
import 'package:patient_flutter/common/text_button_custom.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/screen/registration_screen/registration_screen.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

class ForgotPasswordSheet extends StatelessWidget {
  final VoidCallback onPressed;
  final TextEditingController forgotController;

  const ForgotPasswordSheet({
    super.key,
    required this.onPressed,
    required this.forgotController,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: [
        Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            color: ColorRes.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SheetHandle(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      S.of(context).forgotPassword,
                      style: MyTextStyle.montserratExtraBold(
                        size: 22,
                        color: ColorRes.charcoalGrey,
                      ),
                    ),
                  ),
                  const CloseButtonCustom(),
                ],
              ),
              const SizedBox(height: 20),
              TextWithTextField(
                title: S.of(context).email,
                controller: forgotController,
              ),
              const SizedBox(height: 20),
              TextButtonCustom(
                onPressed: onPressed,
                title: S.of(context).send,
                titleColor: ColorRes.white,
                backgroundColor: ColorRes.crystalBlue,
                horizontalPadding: 0,
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ],
    );
  }
}
