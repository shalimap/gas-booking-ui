import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../data/models/home_mock_data.dart';

/// Horizontally scrollable promotional offer cards.
///
/// Outer height is a fixed 172 dp (not .h) so it does not shrink on small
/// phones. Spacer() removed — replaced with a fixed gap so cards never
/// overflow their containing [SizedBox].
class PromoSection extends StatelessWidget {
  const PromoSection({super.key});

  @override
  Widget build(BuildContext context) {
    final promos = HomeMockData.promos;

    return SizedBox(
      height: 160, // compliant horizontal list height
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMd),
        itemCount: promos.length,
        separatorBuilder: (_, _) =>
            SizedBox(width: AppDimensions.paddingMd),
        itemBuilder: (context, index) => _PromoCard(
          promo: promos[index],
          index: index,
        ),
      ),
    );
  }
}

class _PromoCard extends StatefulWidget {
  final PromoOffer promo;
  final int index;

  const _PromoCard({required this.promo, required this.index});

  @override
  State<_PromoCard> createState() => _PromoCardState();
}

class _PromoCardState extends State<_PromoCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final promo = widget.promo;

    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: () {},
      child: AnimatedScale(
        scale: _pressed ? 0.96 : 1.0,
        duration: const Duration(milliseconds: 120),
        child: Container(
          width: 185.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
            gradient: LinearGradient(
              colors: promo.gradientColors,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: promo.gradientColors[0].withValues(alpha: 0.25),
                blurRadius: 12,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
            child: Stack(
              children: [
                // Decorative circle
                Positioned(
                  right: -16,
                  top: -16,
                  child: Container(
                    width: 80.w,
                    height: 80.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withValues(alpha: 0.06),
                    ),
                  ),
                ),
                // Background icon
                Positioned(
                  right: 8,
                  bottom: -16,
                  child: Icon(
                    promo.icon,
                    size: 58.sp,
                    color: Colors.white.withValues(alpha: 0.09),
                  ),
                ),

                // Content — compact padding to fit perfectly inside height 160
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 8,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Badge chip
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 6.w,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(
                              AppDimensions.radiusRound),
                        ),
                        child: Text(
                          promo.badge,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            fontSize: 8.sp,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ),

                      const SizedBox(height: 6),

                      // Icon + title
                      Row(
                        children: [
                          Icon(
                            promo.icon,
                            size: 16.sp,
                            color: Colors.white.withValues(alpha: 0.9),
                          ),
                          SizedBox(width: 4.w),
                          Flexible(
                            child: Text(
                              promo.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w900,
                                fontSize: 14.sp,
                                letterSpacing: -0.4,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 2),

                      // Subtitle
                      Text(
                        promo.subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: Colors.white.withValues(alpha: 0.75),
                          fontSize: 10.sp,
                          height: 1.2,
                        ),
                      ),

                      const SizedBox(height: 8),

                      // Claim offer row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Claim Offer',
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 11.sp,
                            ),
                          ),
                          Container(
                            width: 20.w,
                            height: 20.w,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.2),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.arrow_forward_rounded,
                              size: 11,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    )
        .animate()
        .fade(delay: (60 * widget.index).ms, duration: 350.ms)
        .slideX(
          begin: 0.05,
          end: 0,
          duration: 350.ms,
          curve: Curves.easeOut,
        );
  }
}
