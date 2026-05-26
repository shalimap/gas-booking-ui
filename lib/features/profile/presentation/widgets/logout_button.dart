import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';

class LogoutButton extends StatelessWidget {
  final VoidCallback? onLogoutTap;

  const LogoutButton({super.key, this.onLogoutTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Elegant Logout Button with luxury red tone
          SizedBox(
            width: double.infinity,
            child: TextButton.icon(
              onPressed: onLogoutTap,
              icon: Icon(
                Icons.logout_rounded,
                color: AppColors.error,
                size: 18.sp,
              ),
              label: Text(
                'Log Out Account',
                style: TextStyle(
                  color: AppColors.error,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w900,
                ),
              ),
              style: TextButton.styleFrom(
                backgroundColor: AppColors.error.withValues(alpha: 0.08),
                padding: EdgeInsets.symmetric(vertical: 14.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r),
                  side: BorderSide(
                    color: AppColors.error.withValues(alpha: 0.18),
                    width: 1.5,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Version Information
          Text(
            'Version 1.0.0 (UAE-Production)',
            style: theme.textTheme.bodySmall?.copyWith(
              color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
              fontSize: 10.sp,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
}
