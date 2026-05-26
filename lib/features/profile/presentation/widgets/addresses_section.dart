import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../data/models/profile_models.dart';

class AddressesSection extends StatelessWidget {
  final Function(AddressModel)? onEditAddress;
  final VoidCallback? onAddAddress;

  const AddressesSection({
    super.key,
    this.onEditAddress,
    this.onAddAddress,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final addresses = [
      const AddressModel(
        id: '1',
        label: 'Dubai Marina Apartment',
        fullAddress: 'Marina Heights Tower, Penthouse 4, Dubai Marina, Dubai',
        isDefault: true,
        icon: Icons.home_work_rounded,
      ),
      const AddressModel(
        id: '2',
        label: 'Abu Dhabi Villa',
        fullAddress: 'Al Bateen Area, West Street, Villa 24, Abu Dhabi',
        isDefault: false,
        icon: Icons.home_rounded,
      ),
      const AddressModel(
        id: '3',
        label: 'Office - Business Bay',
        fullAddress: 'The Opus by Omniyat, Level 10, Office 1002, Dubai',
        isDefault: false,
        icon: Icons.business_rounded,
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
            'Saved Delivery Addresses',
            style: theme.textTheme.titleMedium?.copyWith(
              color: isDark ? AppColors.textPrimaryDark : AppColors.navy,
              fontWeight: FontWeight.w900,
              fontSize: 15.sp,
            ),
          ),
          const SizedBox(height: 12),

          // List of Address Cards
          Column(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(
              addresses.length,
              (index) {
                final addr = addresses[index];
                return Padding(
                  padding: EdgeInsets.only(bottom: 10.h),
                  child: Container(
                    padding: EdgeInsets.all(14.w),
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.surfaceDark : Colors.white,
                      borderRadius: BorderRadius.circular(16.r),
                      border: Border.all(
                        color: addr.isDefault
                            ? AppColors.primaryLight.withValues(alpha: 0.5)
                            : (isDark ? Colors.white12 : Colors.black.withValues(alpha: 0.05)),
                        width: addr.isDefault ? 1.5 : 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: isDark
                              ? Colors.black.withValues(alpha: 0.2)
                              : AppColors.navy.withValues(alpha: 0.03),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Icon in elegant circle
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: addr.isDefault
                                ? AppColors.primaryLight.withValues(alpha: 0.12)
                                : (isDark ? Colors.white.withValues(alpha: 0.05) : Colors.black.withValues(alpha: 0.03)),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            addr.icon,
                            color: addr.isDefault
                                ? AppColors.primaryLight
                                : (isDark ? AppColors.textSecondaryDark : AppColors.navy),
                            size: 18.sp,
                          ),
                        ),
                        SizedBox(width: 12.w),

                        // Title, text, default tag & edit trigger
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Flexible(
                                    child: Text(
                                      addr.label,
                                      style: theme.textTheme.titleSmall?.copyWith(
                                        color: isDark ? AppColors.textPrimaryDark : AppColors.navy,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 13.sp,
                                      ),
                                    ),
                                  ),
                                  if (addr.isDefault) ...[
                                    SizedBox(width: 6.w),
                                    Container(
                                      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 1.5),
                                      decoration: BoxDecoration(
                                        color: AppColors.primaryLight.withValues(alpha: 0.15),
                                        borderRadius: BorderRadius.circular(4.r),
                                      ),
                                      child: Text(
                                        'Default',
                                        style: TextStyle(
                                          color: AppColors.primaryLight,
                                          fontSize: 8.sp,
                                          fontWeight: FontWeight.w900,
                                        ),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                addr.fullAddress,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                                  fontSize: 10.5.sp,
                                  height: 1.3,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 8.w),

                        // Edit Button
                        IconButton(
                          onPressed: () {
                            if (onEditAddress != null) onEditAddress!(addr);
                          },
                          icon: Icon(
                            Icons.edit_outlined,
                            color: AppColors.primaryLight,
                            size: 16.sp,
                          ),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 6),

          // Add New Address outline button in Gold/Navy
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: onAddAddress,
              icon: Icon(Icons.add_location_alt_outlined, size: 16.sp),
              label: const Text('Add New Delivery Address'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primaryLight,
                side: const BorderSide(color: AppColors.primaryLight, width: 1.5),
                padding: EdgeInsets.symmetric(vertical: 12.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14.r),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
