import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/localization/locale_provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';

class LanguageToggle extends StatelessWidget {
  const LanguageToggle({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<LocaleProvider>(
      builder: (context, localeProvider, child) {
        final isEn = localeProvider.locale.languageCode == 'en';
        final theme = Theme.of(context);

        return GestureDetector(
          onTap: () => localeProvider.toggleLocale(),
          child: Container(
            padding: EdgeInsets.symmetric(
                horizontal: AppDimensions.paddingMd, vertical: AppDimensions.paddingSm),
            decoration: BoxDecoration(
              color: theme.brightness == Brightness.dark
                  ? AppColors.surfaceDark
                  : AppColors.surfaceLight,
              borderRadius: BorderRadius.circular(AppDimensions.radiusRound),
              border: Border.all(
                color: AppColors.primaryLight.withValues(alpha: 0.5),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.language,
                  size: AppDimensions.iconSm,
                  color: AppColors.primaryLight,
                ),
                SizedBox(width: AppDimensions.paddingSm),
                Text(
                  isEn ? 'العربية' : 'English',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: AppColors.primaryLight,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
