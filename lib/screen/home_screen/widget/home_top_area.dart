import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/common/brand_mark.dart';
import 'package:patient_flutter/common/pressable.dart';
import 'package:patient_flutter/common/top_bar_area.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/model/user/registration.dart';
import 'package:patient_flutter/screen/notification_screen/notification_screen.dart';
import 'package:patient_flutter/screen/search_screen/search_screen.dart';
import 'package:patient_flutter/utils/app_theme.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

class HomeTopArea extends StatelessWidget {
  final RegistrationData? userData;

  const HomeTopArea({super.key, this.userData});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppTheme.darkOverlay.copyWith(
        systemNavigationBarColor: ColorRes.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Container(
        width: double.infinity,
        clipBehavior: Clip.antiAlias,
        decoration: const BoxDecoration(
          gradient: MyTextStyle.linearTopGradient,
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
        ),
        child: Stack(
          children: [
            const Positioned.fill(child: BrandRingsBackground()),
            SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                S.current.howAreYouEtc,
                                style: MyTextStyle.montserratMedium(
                                  size: 13.5,
                                  color: ColorRes.white.withValues(alpha: 0.7),
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${S.current.hello}, ${userData?.fullname ?? S.current.unKnown}',
                                style: MyTextStyle.montserratExtraBold(
                                  size: 22,
                                  color: ColorRes.white,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        TopBarIconButton(
                          icon: Icons.notifications_none_rounded,
                          iconSize: 23,
                          color: ColorRes.white,
                          background: ColorRes.white.withValues(alpha: 0.12),
                          semanticLabel: S.current.notifications,
                          onTap: () {
                            Get.to(() => const NotificationScreen());
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    Pressable(
                      onTap: () {
                        // Vérifier si la localisation est autorisée
                        Geolocator.isLocationServiceEnabled().then((isEnabled) {
                          if (isEnabled) {
                            // Si la localisation est autorisée, obtenir la position
                            Geolocator.getCurrentPosition().then((
                              Position position,
                            ) {
                              // Naviguer vers SearchScreen avec la position
                              Get.to(
                                () => SearchScreen(userLocation: position),
                              );
                            });
                          } else {
                            // Si la localisation n'est pas autorisée, afficher un message
                            if (!context.mounted) return;
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: Text(S.current.locationPermissionTitle),
                                content: Text(
                                  S.current.locationPermissionMessage,
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    child: Text(S.current.ok),
                                  ),
                                ],
                              ),
                            );
                          }
                        });
                      },
                      child: Container(
                        height: 54,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        decoration: BoxDecoration(
                          color: ColorRes.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: ColorRes.black.withValues(alpha: 0.18),
                              blurRadius: 20,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            const SizedBox(width: 8),
                            const Icon(
                              Icons.search_rounded,
                              color: ColorRes.crystalBlue,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                S.current.searchForDoctorEtc,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: MyTextStyle.montserratMedium(
                                  size: 14.5,
                                  color: ColorRes.battleshipGrey,
                                ),
                              ),
                            ),
                            Container(
                              height: 38,
                              width: 38,
                              decoration: BoxDecoration(
                                color: ColorRes.crystalBlue,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: const Icon(
                                Icons.arrow_forward_rounded,
                                color: ColorRes.white,
                                size: 19,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
