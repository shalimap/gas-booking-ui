import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../data/models/home_mock_data.dart';

/// Recent orders list with cylinder type, date, amount, status badge and reorder button.
class RecentOrders extends StatelessWidget {
  const RecentOrders({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = HomeMockData.recentOrders;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMd),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: List.generate(
          orders.length,
          (index) => Padding(
            padding: EdgeInsets.only(
              bottom: index < orders.length - 1 ? AppDimensions.paddingSm : 0,
            ),
            child: _OrderTile(order: orders[index], index: index),
          ),
        ),
      ),
    );
  }
}

class _OrderTile extends StatefulWidget {
  final RecentOrder order;
  final int index;

  const _OrderTile({required this.order, required this.index});

  @override
  State<_OrderTile> createState() => _OrderTileState();
}

class _OrderTileState extends State<_OrderTile> {
  bool _reordering = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final order = widget.order;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingMd,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF11223E) : Colors.white,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.22 : 0.05),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // ── Cylinder icon ────────────────────
          Container(
            width: 44.w,
            height: 44.w,
            decoration: BoxDecoration(
              color: AppColors.primaryLight.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
            ),
            child: Icon(
              Icons.propane_outlined,
              color: AppColors.primaryLight,
              size: 22.sp,
            ),
          ),

          SizedBox(width: AppDimensions.paddingMd),

          // ── Order details ────────────────────
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  order.cylinderType,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 3),
                Row(
                  children: [
                    Text(
                      order.date,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: isDark ? Colors.white38 : Colors.black38,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 6.w),
                      child: Container(
                        width: 3,
                        height: 3,
                        decoration: BoxDecoration(
                          color: isDark ? Colors.white24 : Colors.black26,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    Text(
                      'AED ${order.price.toStringAsFixed(0)}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: AppColors.primaryLight,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // ── Status badge ─────────────────────
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding:
                    EdgeInsets.symmetric(horizontal: 8.w, vertical: 3),
                decoration: BoxDecoration(
                  color: order.statusColor.withValues(alpha: 0.12),
                  borderRadius:
                      BorderRadius.circular(AppDimensions.radiusRound),
                ),
                child: Text(
                  order.status,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: order.statusColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 6),

              // Reorder button
              GestureDetector(
                onTap: () async {
                  setState(() => _reordering = true);
                  await Future.delayed(const Duration(milliseconds: 800));
                  if (mounted) setState(() => _reordering = false);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4),
                  decoration: BoxDecoration(
                    color: _reordering
                        ? AppColors.primaryLight
                        : AppColors.primaryLight.withValues(alpha: 0.1),
                    borderRadius:
                        BorderRadius.circular(AppDimensions.radiusRound),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (_reordering)
                        SizedBox(
                          width: 10.w,
                          height: 10.w,
                          child: const CircularProgressIndicator(
                            strokeWidth: 1.5,
                            color: Colors.white,
                          ),
                        )
                      else
                        Icon(
                          Icons.refresh_rounded,
                          size: 12.sp,
                          color: AppColors.primaryLight,
                        ),
                      SizedBox(width: 4.w),
                      Text(
                        _reordering ? 'Adding...' : 'Reorder',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: _reordering
                              ? Colors.white
                              : AppColors.primaryLight,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    )
        .animate()
        .fade(delay: (80 * widget.index).ms, duration: 350.ms)
        .slideX(begin: 0.04, end: 0, duration: 350.ms, curve: Curves.easeOut);
  }
}
