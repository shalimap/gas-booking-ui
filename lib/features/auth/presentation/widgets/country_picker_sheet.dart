import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_dimensions.dart';
import '../providers/auth_ui_provider.dart';

class Country {
  final String name;
  final String code;
  final String flag;

  const Country({required this.name, required this.code, required this.flag});
}

class CountryPickerSheet extends StatelessWidget {
  const CountryPickerSheet({super.key});

  static const List<Country> countries = [
    Country(name: 'United Arab Emirates', code: '+971', flag: '🇦🇪'),
    Country(name: 'Saudi Arabia', code: '+966', flag: '🇸🇦'),
    Country(name: 'Oman', code: '+968', flag: '🇴🇲'),
    Country(name: 'Kuwait', code: '+965', flag: '🇰🇼'),
    Country(name: 'Qatar', code: '+974', flag: '🇶🇦'),
    Country(name: 'Bahrain', code: '+973', flag: '🇧🇭'),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppDimensions.radiusLg)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: AppDimensions.paddingSm),
          Container(
            width: 40.w,
            height: 4.h,
            decoration: BoxDecoration(
              color: isDark ? Colors.white24 : Colors.black12,
              borderRadius: BorderRadius.circular(AppDimensions.radiusRound),
            ),
          ),
          SizedBox(height: AppDimensions.paddingMd),
          Text(
            'Select Country',
            style: theme.textTheme.titleLarge,
          ),
          SizedBox(height: AppDimensions.paddingMd),
          Expanded(
            child: ListView.builder(
              itemCount: countries.length,
              padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMd),
              itemBuilder: (context, index) {
                final country = countries[index];
                return ListTile(
                  leading: Text(country.flag, style: TextStyle(fontSize: 24.sp)),
                  title: Text(country.name, style: theme.textTheme.bodyLarge),
                  trailing: Text(country.code, style: theme.textTheme.bodyMedium?.copyWith(
                    color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                  )),
                  onTap: () {
                    context.read<AuthUiProvider>().setCountryCode(country.code);
                    Navigator.pop(context);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
