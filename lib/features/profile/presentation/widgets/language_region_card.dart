import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';

class LanguageRegionCard extends StatefulWidget {
  const LanguageRegionCard({super.key});

  @override
  State<LanguageRegionCard> createState() => _LanguageRegionCardState();
}

class _LanguageRegionCardState extends State<LanguageRegionCard> {
  bool _isEnglish = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Container(
        padding: EdgeInsets.all(AppDimensions.paddingMd),
        decoration: BoxDecoration(
          color: isDark ? AppColors.surfaceDark : Colors.white,
          borderRadius: BorderRadius.circular(24.r), // per spec: BorderRadius.circular(24)
          boxShadow: [
            BoxShadow(
              color: isDark
                  ? Colors.black.withValues(alpha: 0.25)
                  : AppColors.navy.withValues(alpha: 0.05),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Row 1: Language Switcher (Arabic / English toggle)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'App Language',
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: isDark ? AppColors.textPrimaryDark : AppColors.navy,
                        fontWeight: FontWeight.bold,
                        fontSize: 13.sp,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Select bilingual display preference',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                        fontSize: 10.sp,
                      ),
                    ),
                  ],
                ),

                // Language Toggle Pill
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _isEnglish = !_isEnglish;
                    });
                  },
                  child: Container(
                    width: 110.w,
                    height: 32.h,
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: isDark ? Colors.white12 : Colors.black.withValues(alpha: 0.05),
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Stack(
                      children: [
                        // Sliding indicator background in Gold
                        AnimatedAlign(
                          duration: const Duration(milliseconds: 200),
                          curve: Curves.easeInOut,
                          alignment: _isEnglish ? Alignment.centerLeft : Alignment.centerRight,
                          child: Container(
                            width: 53.w,
                            height: 28.h,
                            decoration: BoxDecoration(
                              gradient: AppColors.primaryGradient,
                              borderRadius: BorderRadius.circular(100),
                            ),
                          ),
                        ),
                        
                        // Text options
                        Row(
                          children: [
                            Expanded(
                              child: Center(
                                child: Text(
                                  'EN',
                                  style: TextStyle(
                                    color: _isEnglish ? Colors.white : (isDark ? Colors.white38 : AppColors.navy),
                                    fontSize: 10.sp,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: Center(
                                child: Text(
                                  'العربية',
                                  style: TextStyle(
                                    color: !_isEnglish ? Colors.white : (isDark ? Colors.white38 : AppColors.navy),
                                    fontSize: 10.sp,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),
            Divider(height: 1, color: isDark ? Colors.white12 : Colors.black.withValues(alpha: 0.1)),
            const SizedBox(height: 14),

            // Row 2: Region Indicator
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Region & Territory',
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: isDark ? AppColors.textPrimaryDark : AppColors.navy,
                        fontWeight: FontWeight.bold,
                        fontSize: 13.sp,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Active service and licensing laws',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                        fontSize: 10.sp,
                      ),
                    ),
                  ],
                ),

                // Region selector badge
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                  decoration: BoxDecoration(
                    color: isDark
                        ? AppColors.primaryLight.withValues(alpha: 0.1)
                        : AppColors.navy.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color: AppColors.primaryLight.withValues(alpha: 0.3),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text('🇦🇪', style: TextStyle(fontSize: 14)), // UAE flag
                      SizedBox(width: 6.w),
                      Text(
                        'United Arab Emirates',
                        style: TextStyle(
                          color: isDark ? AppColors.primaryDark : AppColors.navy,
                          fontSize: 10.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),
            Divider(height: 1, color: isDark ? Colors.white12 : Colors.black.withValues(alpha: 0.1)),
            const SizedBox(height: 14),

            // Row 3: Currency Indicator
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Billing Currency',
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: isDark ? AppColors.textPrimaryDark : AppColors.navy,
                        fontWeight: FontWeight.bold,
                        fontSize: 13.sp,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'App-wide standard transaction currency',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                        fontSize: 10.sp,
                      ),
                    ),
                  ],
                ),

                // Currency badge
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.surfaceDark : Colors.white,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color: isDark ? Colors.white12 : Colors.black.withValues(alpha: 0.08),
                      width: 1,
                    ),
                  ),
                  child: Text(
                    'AED (Dirham)',
                    style: TextStyle(
                      color: AppColors.primaryLight,
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
