import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../providers/home_provider.dart';

class CylinderCategories extends StatelessWidget {
  const CylinderCategories({super.key});

  static const List<String> categories = [
    "Domestic",
    "Commercial",
    "Premium",
    "Mini Cylinder",
  ];

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HomeProvider>();

    return SizedBox(
      height: 46.h,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMd),
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = provider.selectedCategory == category;

          return Padding(
            padding: EdgeInsets.only(right: AppDimensions.paddingSm),
            child: FilterChip(
              selected: isSelected,
              label: Text(category),
              onSelected: (_) => provider.setSelectedCategory(category),
              selectedColor: AppColors.primaryLight,
              checkmarkColor: Colors.white,
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : null,
                fontWeight: isSelected ? FontWeight.bold : null,
              ),
            ),
          );
        },
      ),
    );
  }
}
