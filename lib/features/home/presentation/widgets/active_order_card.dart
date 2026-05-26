import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../data/models/home_mock_data.dart';

/// Careem / Talabat-style live order tracking card.
class ActiveOrderCard extends StatelessWidget {
  const ActiveOrderCard({super.key});

  static const _steps = ['Confirmed', 'Assigned', 'On Way', 'Delivered'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final order = HomeMockData.activeOrder;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMd),
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF11223E) : Colors.white,
          borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.07),
              blurRadius: 20,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header strip ──────────────────────
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppDimensions.paddingMd,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFC9A84C), Color(0xFFE4C978)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(AppDimensions.radiusLg),
                  topRight: Radius.circular(AppDimensions.radiusLg),
                ),
              ),
              child: Row(
                children: [
                  const Icon(Icons.local_shipping_rounded,
                      color: Colors.white, size: 18),
                  SizedBox(width: AppDimensions.paddingSm),
                  Expanded(
                    child: Text(
                      'Active Delivery  •  Order #${order.id}',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.2,
                      ),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(AppDimensions.radiusRound),
                    ),
                    child: Text(
                      'ETA: ${order.eta}',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppDimensions.paddingMd,
                vertical: 8,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Step indicator ─────────────────
                  _StepIndicator(
                    steps: _steps,
                    currentStep: order.stepIndex,
                    isDark: isDark,
                  ),

                  SizedBox(height: AppDimensions.paddingSm),

                  // ── Progress bar ───────────────────
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppDimensions.radiusRound),
                    child: LinearProgressIndicator(
                      value: order.progress,
                      minHeight: 3.h,
                      backgroundColor:
                          isDark ? Colors.white12 : Colors.black.withValues(alpha: 0.08),
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        AppColors.primaryLight,
                      ),
                    ),
                  ),

                  SizedBox(height: AppDimensions.paddingSm),

                  // ── Driver info ────────────────────
                  Row(
                    children: [
                      // Avatar with pulse ring
                      Stack(
                        children: [
                          Container(
                            width: 36.w,
                            height: 36.w,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppColors.primaryLight,
                                width: 1.5,
                              ),
                            ),
                            child: CircleAvatar(
                              radius: 16.r,
                              backgroundColor: AppColors.primaryLight.withValues(alpha: 0.15),
                              child: Text(
                                order.riderName.substring(0, 1),
                                style: theme.textTheme.titleMedium?.copyWith(
                                  color: AppColors.primaryLight,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14.sp,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(width: AppDimensions.paddingSm),

                      // Name + rating
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              order.riderName,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Row(
                              children: [
                                const Icon(Icons.star_rounded,
                                    size: 14, color: Color(0xFFF59E0B)),
                                const SizedBox(width: 3),
                                Text(
                                  '${order.riderRating}  •  Delivery Rider',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: isDark
                                        ? Colors.white54
                                        : Colors.black45,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      // Call button
                      _RoundButton(
                        icon: Icons.phone_rounded,
                        color: AppColors.success,
                        onTap: () {},
                      ),
                      SizedBox(width: AppDimensions.paddingSm),
                      // Chat button
                      _RoundButton(
                        icon: Icons.chat_rounded,
                        color: AppColors.primaryLight,
                        onTap: () {},
                      ),
                    ],
                  ),

                  SizedBox(height: AppDimensions.paddingSm),

                  // ── Track Live button ──────────────
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.my_location_rounded, size: 16),
                      label: const Text('Track Live on Map'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0D1F3C),
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(vertical: 10.h),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(AppDimensions.radiusMd),
                        ),
                        elevation: 0,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      )
          .animate()
          .fade(delay: 120.ms, duration: 400.ms)
          .slideY(begin: 0.05, end: 0, duration: 400.ms, curve: Curves.easeOut),
    );
  }
}

// ── Step indicator ────────────────────────────────────────────────────────────

class _StepIndicator extends StatelessWidget {
  final List<String> steps;
  final int currentStep;
  final bool isDark;

  const _StepIndicator({
    required this.steps,
    required this.currentStep,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(steps.length, (i) {
        final isDone = i <= currentStep;
        final isActive = i == currentStep;
        final isLast = i == steps.length - 1;

        return Expanded(
          child: Row(
            children: [
              // Circle
              Tooltip(
                message: steps[i],
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: isActive ? 22.w : 16.w,
                  height: isActive ? 22.w : 16.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isDone ? AppColors.primaryLight : (isDark ? Colors.white12 : Colors.black12),
                    boxShadow: isActive
                        ? [
                            BoxShadow(
                              color: AppColors.primaryLight.withValues(alpha: 0.4),
                              blurRadius: 8,
                              spreadRadius: 1,
                            )
                          ]
                        : null,
                  ),
                  child: Icon(
                    isDone ? Icons.check_rounded : Icons.circle,
                    color: isDone ? Colors.white : Colors.transparent,
                    size: isActive ? 11.sp : 8.sp,
                  ),
                ),
              ),

              // Connector
              if (!isLast)
                Expanded(
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    height: 2.h,
                    decoration: BoxDecoration(
                      color: i < currentStep
                          ? AppColors.primaryLight
                          : (isDark ? Colors.white12 : Colors.black12),
                      borderRadius: BorderRadius.circular(1),
                    ),
                  ),
                ),
            ],
          ),
        );
      }),
    );
  }
}

class _RoundButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _RoundButton({required this.icon, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32.w,
        height: 32.w,
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: color, size: 18.sp),
      ),
    );
  }
}
