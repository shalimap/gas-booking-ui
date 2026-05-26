import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../app/routes/app_routes.dart';
import '../../../../shared/widgets/language_toggle.dart';
import '../../../../shared/widgets/luxury_button.dart';
import '../providers/auth_ui_provider.dart';
import '../widgets/country_picker_sheet.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _phoneController = TextEditingController();
  final _focusNode = FocusNode();
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      setState(() => _isFocused = _focusNode.hasFocus);
    });
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : const Color(0xFFF5F7FA),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height -
                  MediaQuery.of(context).viewPadding.top -
                  MediaQuery.of(context).viewPadding.bottom,
            ),
            child: IntrinsicHeight(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── Top bar ──────────────────────────────────────
                    SizedBox(height: 12.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // App logo mark
                        Container(
                          width: 40.w,
                          height: 40.w,
                          decoration: BoxDecoration(
                            gradient: AppColors.primaryGradient,
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child: Icon(Icons.propane_outlined, color: Colors.white, size: 20.sp),
                        ),
                        const LanguageToggle(),
                      ],
                    ).animate().fade(duration: 400.ms).slideY(begin: -0.15, end: 0),

                    SizedBox(height: 40.h),

                    // ── Hero illustration area ────────────────────────
                    Center(
                      child: Container(
                        width: 90.w,
                        height: 90.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            colors: [Color(0xFF0D1F3C), Color(0xFF1A3560)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primaryLight.withValues(alpha: 0.25),
                              blurRadius: 24,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Icon(Icons.local_fire_department_rounded,
                            color: AppColors.primaryLight, size: 42.sp),
                      ),
                    ).animate().fade(delay: 100.ms, duration: 500.ms).scale(
                        begin: const Offset(0.8, 0.8),
                        end: const Offset(1.0, 1.0),
                        curve: Curves.easeOutBack),

                    SizedBox(height: 28.h),

                    // ── Title ─────────────────────────────────────────
                    Text(
                      l10n.loginTitle,
                      style: theme.textTheme.displaySmall?.copyWith(
                        fontWeight: FontWeight.w900,
                        letterSpacing: -0.8,
                        color: isDark ? Colors.white : AppColors.navy,
                      ),
                    ).animate().fade(delay: 150.ms).slideX(begin: -0.2, end: 0, duration: 500.ms),

                    SizedBox(height: 6.h),

                    Text(
                      l10n.loginSubtitle,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: isDark ? Colors.white54 : Colors.black45,
                        height: 1.4,
                      ),
                    ).animate().fade(delay: 200.ms).slideX(begin: -0.2, end: 0, duration: 500.ms),

                    SizedBox(height: 32.h),

                    // ── Phone number label ────────────────────────────
                    Text(
                      'Phone Number',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13.sp,
                        color: isDark ? Colors.white70 : AppColors.navy,
                        letterSpacing: 0.2,
                      ),
                    ).animate().fade(delay: 250.ms),

                    SizedBox(height: 8.h),

                    // ── Phone input row ───────────────────────────────
                    Consumer<AuthUiProvider>(
                      builder: (context, auth, _) {
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          decoration: BoxDecoration(
                            color: isDark ? AppColors.surfaceDark : Colors.white,
                            borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
                            border: Border.all(
                              color: _isFocused
                                  ? AppColors.primaryLight
                                  : (isDark ? Colors.white12 : Colors.black12),
                              width: _isFocused ? 2 : 1,
                            ),
                            boxShadow: _isFocused
                                ? [
                                    BoxShadow(
                                      color: AppColors.primaryLight.withValues(alpha: 0.12),
                                      blurRadius: 12,
                                      spreadRadius: 2,
                                    ),
                                  ]
                                : [
                                    BoxShadow(
                                      color: Colors.black.withValues(alpha: isDark ? 0.15 : 0.04),
                                      blurRadius: 8,
                                      offset: const Offset(0, 3),
                                    ),
                                  ],
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              // Country code picker button
                              GestureDetector(
                                onTap: () {
                                  showModalBottomSheet(
                                    context: context,
                                    isScrollControlled: true,
                                    backgroundColor: Colors.transparent,
                                    builder: (_) => SizedBox(
                                      height: MediaQuery.of(context).size.height * 0.6,
                                      child: const CountryPickerSheet(),
                                    ),
                                  );
                                },
                                child: Container(
                                  height: 56.h,
                                  padding: EdgeInsets.symmetric(horizontal: 14.w),
                                  decoration: BoxDecoration(
                                    color: isDark
                                        ? Colors.white.withValues(alpha: 0.05)
                                        : AppColors.navy.withValues(alpha: 0.04),
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(AppDimensions.radiusMd),
                                      bottomLeft: Radius.circular(AppDimensions.radiusMd),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        '🇦🇪',
                                        style: TextStyle(fontSize: 18.sp),
                                      ),
                                      SizedBox(width: 6.w),
                                      Text(
                                        auth.selectedCountryCode,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 14.sp,
                                          color: isDark ? Colors.white : AppColors.navy,
                                        ),
                                      ),
                                      SizedBox(width: 2.w),
                                      Icon(
                                        Icons.keyboard_arrow_down_rounded,
                                        size: 18.sp,
                                        color: isDark ? Colors.white54 : Colors.black45,
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                              // Vertical divider
                              Container(
                                width: 1,
                                height: 28.h,
                                color: isDark ? Colors.white12 : Colors.black12,
                              ),

                              // Phone number text field
                              Expanded(
                                child: SizedBox(
                                  height: 56.h,
                                  child: TextField(
                                    controller: _phoneController,
                                    focusNode: _focusNode,
                                    keyboardType: TextInputType.phone,
                                    inputFormatters: [
                                      FilteringTextInputFormatter.digitsOnly,
                                      LengthLimitingTextInputFormatter(10),
                                    ],
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 15.sp,
                                      color: isDark ? Colors.white : AppColors.navy,
                                      letterSpacing: 1.2,
                                    ),
                                    decoration: InputDecoration(
                                      hintText: '50 123 4567',
                                      hintStyle: TextStyle(
                                        color: isDark ? Colors.white30 : Colors.black26,
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.w400,
                                        letterSpacing: 1.2,
                                      ),
                                      border: InputBorder.none,
                                      contentPadding: EdgeInsets.symmetric(
                                        horizontal: 14.w,
                                        vertical: 18.h,
                                      ),
                                      suffixIcon: _phoneController.text.isNotEmpty
                                          ? IconButton(
                                              onPressed: () {
                                                _phoneController.clear();
                                                auth.setPhoneNumber('');
                                                setState(() {});
                                              },
                                              icon: Icon(
                                                Icons.cancel_rounded,
                                                size: 18.sp,
                                                color: isDark ? Colors.white38 : Colors.black26,
                                              ),
                                            )
                                          : null,
                                    ),
                                    onChanged: (val) {
                                      auth.setPhoneNumber(val);
                                      setState(() {});
                                    },
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ).animate().fade(delay: 280.ms).slideY(begin: 0.1, end: 0, duration: 400.ms),

                    SizedBox(height: 10.h),

                    // Helper text
                    Text(
                      'We\'ll send you a verification code to confirm your number.',
                      style: TextStyle(
                        fontSize: 11.sp,
                        color: isDark ? Colors.white38 : Colors.black38,
                        height: 1.4,
                      ),
                    ).animate().fade(delay: 320.ms),

                    const Spacer(),

                    // ── CTA Buttons ───────────────────────────────────
                    Consumer<AuthUiProvider>(
                      builder: (context, auth, _) {
                        return LuxuryButton(
                          text: l10n.continueText,
                          onPressed: () {
                            if (auth.phoneNumber.isNotEmpty) {
                              context.pushNamed(AppRoutes.otp, extra: auth.phoneNumber);
                            }
                          },
                        );
                      },
                    ).animate().fade(delay: 350.ms).slideY(begin: 0.15, end: 0, duration: 400.ms),

                    SizedBox(height: 12.h),

                    LuxuryButton(
                      text: l10n.continueAsGuest,
                      isOutline: true,
                      onPressed: () => context.goNamed(AppRoutes.home),
                    ).animate().fade(delay: 400.ms).slideY(begin: 0.15, end: 0, duration: 400.ms),

                    SizedBox(height: 20.h),

                    // Terms note
                    Center(
                      child: Text.rich(
                        TextSpan(
                          text: 'By continuing, you agree to our ',
                          style: TextStyle(fontSize: 10.sp, color: isDark ? Colors.white38 : Colors.black38),
                          children: [
                            TextSpan(
                              text: 'Terms & Privacy Policy',
                              style: TextStyle(
                                fontSize: 10.sp,
                                color: AppColors.primaryLight,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ).animate().fade(delay: 450.ms),

                    SizedBox(height: 16.h),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
