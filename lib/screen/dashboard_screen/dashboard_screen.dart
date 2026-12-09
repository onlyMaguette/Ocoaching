import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:patient_flutter/generated/l10n.dart';
import 'package:patient_flutter/screen/appointment_screen/appointment_screen.dart';
import 'package:patient_flutter/screen/dashboard_screen/dashboard_screen_controller.dart';
import 'package:patient_flutter/screen/dashboard_screen/widget/custom_animated_bottom_bar.dart';
import 'package:patient_flutter/screen/home_screen/home_screen.dart';
import 'package:patient_flutter/screen/message_screen/message_screen.dart';
import 'package:patient_flutter/screen/profile_screen/profile_screen.dart';
import 'package:patient_flutter/screen/specialists_screen/specialists_screen.dart';
import 'package:patient_flutter/utils/asset_res.dart';
import 'package:patient_flutter/utils/color_res.dart';

const bottomSheetStyle = TextStyle(fontSize: 12.5);

class DashboardScreen extends StatelessWidget {
  final Position? userLocation; // Modifier le type de Position à Position?

  const DashboardScreen({super.key, this.userLocation});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DashboardScreenController());
    return GetBuilder(
      init: controller,
      builder: (context) {
        return Scaffold(
          backgroundColor: ColorRes.snowDrift,
          extendBody: false,
          bottomNavigationBar: _buildBottomBar(controller),
          body: AnimatedSwitcher(
            duration: const Duration(milliseconds: 260),
            switchInCurve: Curves.easeOutCubic,
            switchOutCurve: Curves.easeInCubic,
            transitionBuilder: (child, animation) => FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 0.015),
                  end: Offset.zero,
                ).animate(animation),
                child: child,
              ),
            ),
            child: KeyedSubtree(
              key: ValueKey(controller.currentIndex),
              child: controller.currentIndex == 0
                  ? const HomeScreen()
                  : controller.currentIndex == 1
                  ? SpecialistsScreen(userLocation: userLocation)
                  : controller.currentIndex == 2
                  ? const AppointmentScreen()
                  : controller.currentIndex == 3
                  ? const MessageScreen()
                  : const ProfileScreen(),
            ),
          ),
        );
      },
    );
  }

  Widget _buildBottomBar(DashboardScreenController controller) {
    return CustomAnimatedBottomBar(
      containerHeight: 60,
      selectedIndex: controller.currentIndex,
      showElevation: true,
      curve: Curves.easeIn,
      onItemSelected: controller.onItemSelected,
      items: [
        BottomNavyBarItem(
          image: Icon(
            Icons.home_rounded,
            color: controller.currentIndex == 0
                ? ColorRes.white
                : ColorRes.grey,
          ),
          title: Text(S.current.home, style: bottomSheetStyle),
        ),
        BottomNavyBarItem(
          image: Icon(
            Icons.self_improvement_rounded,
            color: controller.currentIndex == 1
                ? ColorRes.white
                : ColorRes.grey,
          ),
          title: Text(S.current.specialists, style: bottomSheetStyle),
        ),
        BottomNavyBarItem(
          image: Stack(
            clipBehavior: Clip.none,
            children: [
              Icon(
                Icons.event_note_rounded,
                color: controller.currentIndex == 2
                    ? ColorRes.white
                    : ColorRes.grey,
              ),
              if (controller.appointmentNotifications > 0)
                Positioned(
                  top: -2,
                  right: -6,
                  child: Container(
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: ColorRes.lightRed,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: ColorRes.white, width: 1.5),
                    ),
                    child: Text(
                      '${controller.appointmentNotifications}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 9.5,
                        height: 1.2,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          title: Text(S.current.appointments, style: bottomSheetStyle),
        ),
        BottomNavyBarItem(
          image: Image.asset(
            AssetRes.icQuote,
            width: 21,
            color: controller.currentIndex == 3
                ? ColorRes.white
                : ColorRes.grey,
          ),
          title: Text(S.current.messages, style: bottomSheetStyle),
        ),
        BottomNavyBarItem(
          image: Icon(
            Icons.person_rounded,
            color: controller.currentIndex == 4
                ? ColorRes.white
                : ColorRes.grey,
          ),
          title: Text(S.current.profile, style: bottomSheetStyle),
        ),
      ],
    );
  }
}
