import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';

class SupportHelpGrid extends StatelessWidget {
  final Function(String)? onSupportTap;

  const SupportHelpGrid({super.key, this.onSupportTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final supportItems = [
      _SupportItem(
        id: 'whatsapp',
        title: 'WhatsApp Support',
        subtitle: '24/7 Chat Help',
        icon: Icons.chat_bubble_outline_rounded,
        color: AppColors.success,
      ),
      _SupportItem(
        id: 'call',
        title: 'Call Center',
        subtitle: 'Instant Voice Help',
        icon: Icons.phone_in_talk_rounded,
        color: AppColors.primaryLight,
      ),
      _SupportItem(
        id: 'faq',
        title: 'FAQ & Tutorials',
        subtitle: 'Read self-help guides',
        icon: Icons.question_answer_outlined,
        color: AppColors.warning,
      ),
      _SupportItem(
        id: 'emergency',
        title: 'Emergency Help',
        subtitle: 'Gas leak / Danger',
        icon: Icons.error_outline_rounded,
        color: AppColors.error,
      ),
    ];

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Title
          Text(
            'Support & Assistance',
            style: theme.textTheme.titleMedium?.copyWith(
              color: isDark ? AppColors.textPrimaryDark : AppColors.navy,
              fontWeight: FontWeight.w900,
              fontSize: 15.sp,
            ),
          ),
          const SizedBox(height: 12),

          // Compact 2x2 Grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: supportItems.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12.w,
              mainAxisSpacing: 12.h,
              childAspectRatio: 1.6, // compact grid height
            ),
            itemBuilder: (context, index) {
              final item = supportItems[index];

              return GestureDetector(
                onTap: () {
                  if (onSupportTap != null) onSupportTap!(item.id);
                },
                child: Container(
                  padding: EdgeInsets.all(12.w),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.surfaceDark : Colors.white,
                    borderRadius: BorderRadius.circular(16.r),
                    border: Border.all(
                      color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.black.withValues(alpha: 0.05),
                      width: 1,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: isDark
                            ? Colors.black.withValues(alpha: 0.25)
                            : AppColors.navy.withValues(alpha: 0.03),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Icon in a subtle tint circle
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: item.color.withValues(alpha: 0.12),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          item.icon,
                          color: item.color,
                          size: 16.sp,
                        ),
                      ),
                      const SizedBox(height: 6),

                      // Card Text details
                      Text(
                        item.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: isDark ? AppColors.textPrimaryDark : AppColors.navy,
                          fontWeight: FontWeight.bold,
                          fontSize: 12.sp,
                        ),
                      ),
                      const SizedBox(height: 1),
                      Text(
                        item.subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                          fontSize: 9.5.sp,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _SupportItem {
  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;

  const _SupportItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
  });
}
