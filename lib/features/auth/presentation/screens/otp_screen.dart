import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import '../../../../app/routes/app_routes.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../shared/widgets/luxury_button.dart';
import '../providers/auth_ui_provider.dart';
import '../widgets/otp_input_row.dart';

class OtpScreen extends StatelessWidget {
  final String phoneNumber;

  const OtpScreen({super.key, required this.phoneNumber});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final countryCode = context.read<AuthUiProvider>().selectedCountryCode;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => context.pop(),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(AppDimensions.paddingLg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.otpTitle,
                style: theme.textTheme.displayMedium,
              ).animate().fade().slideX(begin: -0.2, end: 0, duration: 500.ms),
              SizedBox(height: AppDimensions.paddingSm),
              RichText(
                text: TextSpan(
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: theme.brightness == Brightness.dark ? Colors.white54 : Colors.black54,
                  ),
                  children: [
                    TextSpan(text: '${l10n.otpSubtitle}\n'),
                    TextSpan(
                      text: '$countryCode $phoneNumber',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: AppColors.primaryLight,
                      ),
                    ),
                  ],
                ),
              ).animate().fade(delay: 100.ms).slideX(begin: -0.2, end: 0, duration: 500.ms),
              SizedBox(height: AppDimensions.paddingXxl),
              OtpInputRow(
                length: 4,
                onCompleted: (otp) {
                  // Auto-submit OTP
                  context.goNamed(AppRoutes.home);
                },
              ).animate().fade(delay: 200.ms).slideY(begin: 0.2, end: 0, duration: 500.ms),
              SizedBox(height: AppDimensions.paddingXl),
              Center(
                child: TextButton(
                  onPressed: () {},
                  child: Text(
                    l10n.resendCode,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: theme.brightness == Brightness.dark ? Colors.white70 : Colors.black87,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ).animate().fade(delay: 300.ms),
              const Spacer(),
              LuxuryButton(
                text: l10n.verify,
                onPressed: () {
                  context.goNamed(AppRoutes.home);
                },
              ).animate().fade(delay: 400.ms).slideY(begin: 0.2, end: 0, duration: 500.ms),
              SizedBox(height: AppDimensions.paddingMd),
            ],
          ),
        ),
      ),
    );
  }
}
