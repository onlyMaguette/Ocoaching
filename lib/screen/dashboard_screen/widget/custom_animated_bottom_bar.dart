import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/font_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

class CustomAnimatedBottomBar extends StatelessWidget {
  const CustomAnimatedBottomBar({
    super.key,
    this.selectedIndex = 0,
    this.showElevation = true,
    this.backgroundColor,
    this.containerHeight = 50,
    this.animationDuration = const Duration(milliseconds: 250),
    this.mainAxisAlignment = MainAxisAlignment.spaceBetween,
    required this.items,
    required this.onItemSelected,
    this.curve = Curves.linear,
  }) : assert(items.length >= 2 && items.length <= 5);

  final int selectedIndex;
  final Color? backgroundColor;
  final bool showElevation;
  final Duration animationDuration;
  final List<BottomNavyBarItem> items;
  final ValueChanged<int> onItemSelected;
  final MainAxisAlignment mainAxisAlignment;
  final double containerHeight;
  final Curve curve;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: backgroundColor ?? ColorRes.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(26)),
        boxShadow: [
          if (showElevation)
            BoxShadow(
              color: ColorRes.crystalBlue.withValues(alpha: 0.08),
              blurRadius: 24,
              offset: const Offset(0, -6),
            ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Container(
          width: double.infinity,
          height: containerHeight + 12,
          padding: const EdgeInsets.fromLTRB(10, 10, 10, 8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              for (var index = 0; index < items.length; index++)
                Expanded(
                  flex: index == selectedIndex ? 8 : 3,
                  child: Semantics(
                    button: true,
                    selected: index == selectedIndex,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        if (index != selectedIndex) {
                          HapticFeedback.selectionClick();
                        }
                        onItemSelected(index);
                      },
                      child: _ItemWidget(
                        item: items[index],
                        isSelected: index == selectedIndex,
                        animationDuration: animationDuration,
                        curve: curve,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ItemWidget extends StatelessWidget {
  final bool isSelected;
  final BottomNavyBarItem item;
  final Duration animationDuration;
  final Curve curve;

  const _ItemWidget({
    required this.isSelected,
    required this.item,
    required this.animationDuration,
    this.curve = Curves.linear,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      height: double.maxFinite,
      margin: const EdgeInsets.symmetric(horizontal: 3),
      padding: EdgeInsets.symmetric(horizontal: isSelected ? 10 : 0),
      duration: animationDuration,
      curve: Curves.easeOutCubic,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: isSelected ? MyTextStyle.linearTopGradient : null,
        boxShadow: isSelected
            ? [
                BoxShadow(
                  color: ColorRes.crystalBlue.withValues(alpha: 0.25),
                  blurRadius: 12,
                  offset: const Offset(0, 5),
                ),
              ]
            : null,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          AnimatedScale(
            scale: isSelected ? 1 : 0.92,
            duration: animationDuration,
            child: IconTheme.merge(
              data: const IconThemeData(size: 24),
              child: item.image,
            ),
          ),
          Flexible(
            child: AnimatedSize(
              duration: animationDuration,
              curve: Curves.easeOutCubic,
              child: isSelected
                  ? Padding(
                      padding: const EdgeInsetsDirectional.only(start: 7),
                      child: DefaultTextStyle.merge(
                        style: const TextStyle(
                          color: ColorRes.white,
                          fontFamily: FontRes.semiBold,
                          fontSize: 12,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        softWrap: false,
                        textAlign: item.textAlign,
                        child: item.title,
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          ),
        ],
      ),
    );
  }
}

class BottomNavyBarItem {
  BottomNavyBarItem({required this.image, required this.title, this.textAlign});

  final Widget image;
  final Widget title;
  final TextAlign? textAlign;
}
