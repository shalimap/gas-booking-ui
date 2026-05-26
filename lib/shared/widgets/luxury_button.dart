import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';

class LuxuryButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isOutline;
  final bool isLoading;

  const LuxuryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isOutline = false,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AnimatedContainer(
      duration: 300.ms,
      height: AppDimensions.buttonHeight,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
        gradient: isOutline ? null : AppColors.primaryGradient,
        border: isOutline ? Border.all(color: AppColors.primaryLight, width: 2) : null,
        boxShadow: isOutline
            ? null
            : [
                BoxShadow(
                  color: AppColors.primaryLight.withValues(alpha:0.3),
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                )
              ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
          onTap: isLoading ? null : onPressed,
          child: Center(
            child: isLoading
                ? SizedBox(
                    width: 24.w,
                    height: 24.w,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: isOutline ? AppColors.primaryLight : AppColors.navy,
                    ),
                  )
                : Text(
                    text,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: isOutline
                          ? AppColors.primaryLight
                          : AppColors.navy,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
          ),
        ),
      ),
    ).animate(target: isLoading ? 1 : 0).shimmer(duration: 1000.ms, color: Colors.white.withValues(alpha:0.5));
  }
}
