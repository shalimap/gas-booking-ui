import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../data/models/home_mock_data.dart';

/// Horizontally scrollable safety tip cards.
class SafetyTipsSection extends StatelessWidget {
  const SafetyTipsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final tips = HomeMockData.safetyTips;

    return SizedBox(
      height: 160, // compliant horizontal list height
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMd),
        itemCount: tips.length,
        separatorBuilder: (_, _) => SizedBox(width: AppDimensions.paddingMd),
        itemBuilder: (context, index) => _SafetyCard(
          tip: tips[index],
          index: index,
        ),
      ),
    );
  }
}

class _SafetyCard extends StatelessWidget {
  final SafetyTip tip;
  final int index;

  const _SafetyCard({required this.tip, required this.index});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      width: 185.w,
      padding: EdgeInsets.all(AppDimensions.paddingMd),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF11223E) : Colors.white,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
        border: Border.all(
          color: tip.color.withValues(alpha: 0.18),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon
          Container(
            width: 38.w,
            height: 38.w,
            decoration: BoxDecoration(
              color: tip.color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
            ),
            child: Icon(tip.icon, color: tip.color, size: 20.sp),
          ),

          SizedBox(height: AppDimensions.paddingSm),

          // Title
          Text(
            tip.title,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
              letterSpacing: -0.2,
            ),
          ),

          SizedBox(height: 4.h),

          // Body
          Text(
            tip.body,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodySmall?.copyWith(
              color: isDark ? Colors.white54 : Colors.black45,
              height: 1.4,
            ),
          ),
        ],
      ),
    )
        .animate()
        .fade(delay: (60 * index).ms, duration: 350.ms)
        .slideX(begin: 0.06, end: 0, duration: 350.ms, curve: Curves.easeOut);
  }
}
