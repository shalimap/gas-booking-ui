import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_dimensions.dart';

/// Hero CTA card — "Book Gas Instantly".
///
/// Layout: content `Column` + `_CylinderIllustration` sit in a `Row` inside
/// a `Stack`. No fixed height on the outer Container — the card sizes to its
/// own content, preventing overflow on any screen size.
class HeroBookingCard extends StatelessWidget {
  const HeroBookingCard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMd),
      child: AspectRatio(
        aspectRatio: 2.35,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
            gradient: const LinearGradient(
              colors: [Color(0xFF0D1F3C), Color(0xFF1A3560), Color(0xFF0D1F3C)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              stops: [0.0, 0.55, 1.0],
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF0D1F3C).withValues(alpha: 0.30),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
            child: Stack(
              children: [
                // ── Decorative circles ─────────────────────────────────────
                Positioned(
                  right: -28,
                  top: -28,
                  child: Container(
                    width: 150.w,
                    height: 150.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withValues(alpha: 0.04),
                    ),
                  ),
                ),
                Positioned(
                  right: 28,
                  top: 18,
                  child: Container(
                    width: 80.w,
                    height: 80.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withValues(alpha: 0.04),
                    ),
                  ),
                ),

                // ── Gold accent bar ────────────────────────────────────────
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 3,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color(0xFFC9A84C),
                          Color(0xFFE4C978),
                          Color(0xFFC9A84C),
                        ],
                      ),
                    ),
                  ),
                ),

                // ── Main content: text column + cylinder ───────────────────
                Padding(
                  padding: EdgeInsets.fromLTRB(16.w, 12, 12.w, 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      // Text + CTA buttons
                      Flexible(
                        fit: FlexFit.tight,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // UAE Certified badge
                            _CertifiedBadge(theme: theme),

                            const SizedBox(height: 6),

                            // Headline
                            Text(
                              'Book Gas Instantly',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.titleLarge?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w900,
                                fontSize: 18.sp,
                                height: 1.15,
                                letterSpacing: -0.6,
                              ),
                            ),

                            const SizedBox(height: 4),

                            // Subtitle
                            Text(
                              'Fast & safe LPG delivery at your doorstep',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: Colors.white.withValues(alpha: 0.65),
                                fontSize: 10.sp,
                                height: 1.3,
                              ),
                            ),

                            // ── Replaces Spacer — fixed gap, no overflow ───
                            const SizedBox(height: 10),

                            // CTA buttons
                            Row(
                              children: [
                                Flexible(
                                  child: _HeroButton(
                                    label: 'Book Now',
                                    isPrimary: true,
                                    icon: Icons.add_shopping_cart_rounded,
                                    onTap: () {},
                                  ),
                                ),
                                SizedBox(width: 6.w),
                                Flexible(
                                  child: _HeroButton(
                                    label: 'Track',
                                    isPrimary: false,
                                    icon: Icons.my_location_rounded,
                                    onTap: () {},
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(width: 4.w),

                      // Cylinder — floats alongside text, no Positioned needed
                      _CylinderIllustration()
                          .animate(onPlay: (c) => c.repeat(reverse: true))
                          .moveY(
                            begin: 0,
                            end: -4,
                            duration: 2500.ms,
                            curve: Curves.easeInOut,
                          ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      )
          .animate()
          .fade(delay: 80.ms, duration: 400.ms)
          .slideY(begin: 0.05, end: 0, duration: 400.ms, curve: Curves.easeOut),
    );
  }
}

// ── Badge ────────────────────────────────────────────────────────────────────

class _CertifiedBadge extends StatelessWidget {
  final ThemeData theme;
  const _CertifiedBadge({required this.theme});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFC9A84C).withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(AppDimensions.radiusRound),
        border: Border.all(
          color: const Color(0xFFC9A84C).withValues(alpha: 0.4),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.verified_rounded,
            size: 11,
            color: Color(0xFFE4C978),
          ),
          const SizedBox(width: 4),
          Text(
            'UAE Certified Delivery',
            style: theme.textTheme.labelSmall?.copyWith(
              color: const Color(0xFFE4C978),
              fontWeight: FontWeight.bold,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Hero button ───────────────────────────────────────────────────────────────

class _HeroButton extends StatelessWidget {
  final String label;
  final bool isPrimary;
  final IconData icon;
  final VoidCallback onTap;

  const _HeroButton({
    required this.label,
    required this.isPrimary,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8),
        decoration: BoxDecoration(
          color: isPrimary
              ? const Color(0xFFC9A84C)
              : Colors.white.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
          border: isPrimary
              ? null
              : Border.all(color: Colors.white.withValues(alpha: 0.3)),
          boxShadow: isPrimary
              ? [
                  BoxShadow(
                    color: const Color(0xFFC9A84C).withValues(alpha: 0.35),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 15.sp, color: Colors.white),
            const SizedBox(width: 5),
            Text(
              label,
              style: theme.textTheme.labelMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Cylinder illustration ─────────────────────────────────────────────────────
// Uses fixed dp heights (not .h) to stay proportional on all screen sizes.

class _CylinderIllustration extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 70.w,
      height: 110, // fixed dp — compact & consistent across screen heights
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Body
          Container(
            width: 38.w,
            height: 85,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.r),
              gradient: const LinearGradient(
                colors: [
                  Color(0xFFE4C978),
                  Color(0xFFC9A84C),
                  Color(0xFF9A7A30),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFC9A84C).withValues(alpha: 0.30),
                  blurRadius: 10,
                  offset: const Offset(2, 4),
                ),
              ],
            ),
          ),
          // Top cap
          Positioned(
            top: 0,
            child: Container(
              width: 32.w,
              height: 12,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5.r),
                color: const Color(0xFFE4C978),
              ),
            ),
          ),
          // Valve
          Positioned(
            top: 0,
            child: Transform.translate(
              offset: const Offset(0, -5),
              child: Container(
                width: 10.w,
                height: 10,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
            ),
          ),
          // Label panel
          Positioned(
            top: 24,
            child: Container(
              width: 26.w,
              height: 32,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(4.r),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(
                    child: Icon(
                      Icons.local_fire_department_rounded,
                      size: 12.sp,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Center(
                    child: Text(
                      'LPG',
                      style: TextStyle(
                        fontSize: 7.sp,
                        color: Colors.white70,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
