import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';

class AppSettingsCard extends StatefulWidget {
  const AppSettingsCard({super.key});

  @override
  State<AppSettingsCard> createState() => _AppSettingsCardState();
}

class _AppSettingsCardState extends State<AppSettingsCard> {
  bool _darkMode = false;
  bool _notifications = true;
  bool _faceId = true;
  bool _refillReminders = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final settings = [
      _SettingSwitchItem(
        title: 'Dark Mode Theme',
        subtitle: 'Toggle deep navy night aesthetic',
        icon: Icons.dark_mode_outlined,
        value: _darkMode,
        onChanged: (val) {
          setState(() {
            _darkMode = val;
          });
        },
      ),
      _SettingSwitchItem(
        title: 'Push Notifications',
        subtitle: 'Enable live delivery progress and alerts',
        icon: Icons.notifications_active_outlined,
        value: _notifications,
        onChanged: (val) {
          setState(() {
            _notifications = val;
          });
        },
      ),
      _SettingSwitchItem(
        title: 'Face ID / Biometric Login',
        subtitle: 'Enable secure swift sign-in',
        icon: Icons.fingerprint_rounded,
        value: _faceId,
        onChanged: (val) {
          setState(() {
            _faceId = val;
          });
        },
      ),
      _SettingSwitchItem(
        title: 'Auto Refill Reminders',
        subtitle: 'Alert when cylinder is running low',
        icon: Icons.calendar_today_rounded,
        value: _refillReminders,
        onChanged: (val) {
          setState(() {
            _refillReminders = val;
          });
        },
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
            itemCount: settings.length,
            separatorBuilder: (context, index) => Divider(
              height: 1,
              thickness: 0.8,
              color: isDark ? Colors.white12 : Colors.black.withValues(alpha: 0.05),
            ),
            itemBuilder: (context, index) {
              final item = settings[index];

              return Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.paddingMd,
                  vertical: 12.h,
                ),
                child: Row(
                  children: [
                    // Icon inside elegant circle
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
                        size: 18.sp,
                      ),
                    ),
                    SizedBox(width: AppDimensions.paddingMd),

                    // Title & Subtitle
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
                              fontSize: 13.sp,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            item.subtitle,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                              fontSize: 9.5.sp,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Cuomo switch in Premium Gold Accent
                    CupertinoSwitch(
                      value: item.value,
                      activeTrackColor: AppColors.primaryLight,
                      inactiveTrackColor: isDark ? Colors.white24 : Colors.black12,
                      onChanged: item.onChanged,
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _SettingSwitchItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _SettingSwitchItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.value,
    required this.onChanged,
  });
}
