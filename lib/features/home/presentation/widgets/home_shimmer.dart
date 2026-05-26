import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../shared/widgets/app_shimmer.dart';

class HomeShimmer extends StatelessWidget {
  const HomeShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(AppDimensions.paddingMd),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppShimmer(width: 80.w, height: 16.h),
                  SizedBox(height: AppDimensions.paddingSm),
                  AppShimmer(width: 140.w, height: 28.h),
                ],
              ),
              AppShimmer(width: 48.w, height: 48.w, borderRadius: BorderRadius.circular(100)),
            ],
          ),
          SizedBox(height: AppDimensions.paddingXl),
          AppShimmer(width: double.infinity, height: 180.h, borderRadius: BorderRadius.circular(AppDimensions.radiusLg)),
          SizedBox(height: AppDimensions.paddingXl),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(
              4,
              (index) => AppShimmer(width: 70.w, height: 70.w, borderRadius: BorderRadius.circular(AppDimensions.radiusMd)),
            ),
          ),
          SizedBox(height: AppDimensions.paddingXl),
          AppShimmer(width: 150.w, height: 20.h),
          SizedBox(height: AppDimensions.paddingMd),
          AppShimmer(width: double.infinity, height: 110.h, borderRadius: BorderRadius.circular(AppDimensions.radiusLg)),
          SizedBox(height: AppDimensions.paddingXl),
          AppShimmer(width: 120.w, height: 20.h),
          SizedBox(height: AppDimensions.paddingMd),
          Row(
            children: List.generate(
              2,
              (index) => Padding(
                padding: EdgeInsets.only(right: AppDimensions.paddingMd),
                child: AppShimmer(width: 160.w, height: 220.h, borderRadius: BorderRadius.circular(AppDimensions.radiusLg)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
