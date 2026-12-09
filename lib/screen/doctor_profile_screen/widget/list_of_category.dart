import 'package:flutter/material.dart';
import 'package:patient_flutter/utils/color_res.dart';
import 'package:patient_flutter/utils/my_text_style.dart';

class ListOfCategory extends StatelessWidget {
  final List<String> categories;
  final int selectedCategoryIndex;
  final Function(int index) onCategoryChange;

  const ListOfCategory({
    super.key,
    required this.categories,
    required this.selectedCategoryIndex,
    required this.onCategoryChange,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      margin: const EdgeInsets.symmetric(vertical: 5),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final selected = selectedCategoryIndex == index;
          return GestureDetector(
            onTap: () => onCategoryChange(index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
              padding: const EdgeInsets.symmetric(horizontal: 18),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: selected ? ColorRes.crystalBlue : ColorRes.white,
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color: selected ? ColorRes.crystalBlue : ColorRes.mercury,
                ),
              ),
              child: Text(
                categories[index],
                style: MyTextStyle.montserratSemiBold(
                  size: 13.5,
                  color: selected ? ColorRes.white : ColorRes.davyGrey,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
