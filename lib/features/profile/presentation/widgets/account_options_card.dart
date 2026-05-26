import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';

class AccountOptionsCard extends StatelessWidget {
  final Function(String)? onOptionTap;

  const AccountOptionsCard({super.key, this.onOptionTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final options = [
      _OptionItem(
        id: 'personal',
        icon: Icons.person_outline_rounded,
        title: 'Personal Information',
        subtitle: 'Manage your name, email & verified identity',
      ),
      _OptionItem(
        id: 'orders',
        icon: Icons.receipt_long_rounded,
        title: 'Order History',
        subtitle: 'View your ongoing and completed cylinder deliveries',
      ),
      _OptionItem(
        id: 'subscriptions',
        icon: Icons.card_membership_rounded,
        title: 'Subscription Plans',
        subtitle: 'Manage your monthly auto-fill packages',
      ),
      _OptionItem(
        id: 'addresses',
        icon: Icons.location_on_outlined,
        title: 'Saved Addresses',
        subtitle: 'Dubai Marina, Abu Dhabi, and Business Bay',
      ),
      _OptionItem(
        id: 'payments',
        icon: Icons.payment_rounded,
        title: 'Payment Methods',
        subtitle: 'Visa **** 4582, Mastercard, and Apple Pay',
      ),
      _OptionItem(
        id: 'notifications',
        icon: Icons.notifications_none_rounded,
        title: 'Notifications',
        subtitle: 'Configure order tracking alerts and promo news',
      ),
      _OptionItem(
        id: 'security',
        icon: Icons.security_rounded,
        title: 'Security & Privacy',
        subtitle: 'Face ID login, passcode, and app lock',
      ),
    ];

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Container(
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
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24.r),
          child: ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(), // no internal scroll
            itemCount: options.length,
            separatorBuilder: (context, index) => Divider(
              height: 1,
              thickness: 0.8,
              color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.black.withValues(alpha: 0.05),
            ),
            itemBuilder: (context, index) {
              final item = options[index];
              return InkWell(
                onTap: () {
                  if (onOptionTap != null) onOptionTap!(item.id);
                },
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppDimensions.paddingMd,
                    vertical: 12.h,
                  ),
                  child: Row(
                    children: [
                      // Leading Icon inside elegant Navy/Gold container
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: isDark
                              ? AppColors.primaryLight.withValues(alpha: 0.08)
                              : AppColors.navy.withValues(alpha: 0.05),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          item.icon,
                          color: isDark ? AppColors.primaryDark : AppColors.navy,
                          size: 20.sp,
                        ),
                      ),
                      SizedBox(width: AppDimensions.paddingMd),

                      // Title & Subtitle Column
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.title,
                              style: theme.textTheme.titleSmall?.copyWith(
                                color: isDark ? AppColors.textPrimaryDark : AppColors.navy,
                                fontWeight: FontWeight.bold,
                                fontSize: 13.5.sp,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              item.subtitle,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                                fontSize: 10.5.sp,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Elegant Chevron icon in gold
                      Icon(
                        Icons.chevron_right_rounded,
                        color: AppColors.primaryLight,
                        size: 20.sp,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _OptionItem {
  final String id;
  final IconData icon;
  final String title;
  final String subtitle;

  const _OptionItem({
    required this.id,
    required this.icon,
    required this.title,
    required this.subtitle,
  });
}
