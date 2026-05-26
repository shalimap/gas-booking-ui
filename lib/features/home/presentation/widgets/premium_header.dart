import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../shared/widgets/language_toggle.dart';

/// Top greeting bar — used inside the SliverAppBar's flexibleSpace.
class PremiumHeader extends StatelessWidget {
  const PremiumHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final now = DateTime.now();
    final greeting = now.hour < 12
        ? 'Good Morning'
        : now.hour < 17
            ? 'Good Afternoon'
            : 'Good Evening';

    return Container(
      color: theme.scaffoldBackgroundColor,
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingMd,
        vertical: AppDimensions.paddingSm,
      ),
      child: Row(
        children: [
          // ── Left: greeting + name ────────────────
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Text(
                      greeting,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: isDark
                            ? AppColors.textSecondaryDark
                            : AppColors.textSecondaryLight,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text('👋')
                        .animate(
                          onPlay: (c) => c.repeat(reverse: true),
                        )
                        .rotate(
                          begin: -0.06,
                          end: 0.06,
                          duration: 800.ms,
                          curve: Curves.easeInOut,
                        ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  'Faisal Al-Rashidi',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                  ),
                ),
              ],
            ),
          ),

          // ── Right: language toggle + notification + avatar ──
          const LanguageToggle(),
          SizedBox(width: AppDimensions.paddingSm),

          // Notification bell with badge
          Stack(
            clipBehavior: Clip.none,
            children: [
              _IconCircle(
                icon: Icons.notifications_outlined,
                isDark: isDark,
                onTap: () {},
              ),
              Positioned(
                right: 6.w,
                top: 6.h,
                child: Container(
                  width: 9.w,
                  height: 9.w,
                  decoration: BoxDecoration(
                    color: AppColors.error,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: theme.scaffoldBackgroundColor,
                      width: 1.5,
                    ),
                  ),
                )
                    .animate(onPlay: (c) => c.repeat(reverse: true))
                    .scale(
                      begin: const Offset(1, 1),
                      end: const Offset(1.25, 1.25),
                      duration: 1.2.seconds,
                    ),
              ),
            ],
          ),

          SizedBox(width: AppDimensions.paddingSm),

          // Profile avatar
          GestureDetector(
            onTap: () {},
            child: CircleAvatar(
              radius: 20.r,
              backgroundColor: AppColors.primaryLight,
              child: Text(
                'F',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            )
                .animate(onPlay: (c) => c.repeat(reverse: true))
                .scale(
                  begin: const Offset(1, 1),
                  end: const Offset(1.04, 1.04),
                  duration: 2.seconds,
                ),
          ),
        ],
      ),
    ).animate().fade(duration: 350.ms).slideY(begin: -0.06, end: 0);
  }
}

class _IconCircle extends StatelessWidget {
  final IconData icon;
  final bool isDark;
  final VoidCallback onTap;

  const _IconCircle({
    required this.icon,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40.w,
        height: 40.w,
        decoration: BoxDecoration(
          color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(
          icon,
          size: 22.sp,
          color: isDark ? Colors.white70 : AppColors.textPrimaryLight,
        ),
      ),
    );
  }
}
