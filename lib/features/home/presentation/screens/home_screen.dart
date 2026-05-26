import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../providers/home_provider.dart';
import '../widgets/home_shimmer.dart';
import '../widgets/premium_header.dart';
import '../widgets/location_card.dart';
import '../widgets/hero_booking_card.dart';
import '../widgets/quick_actions_grid.dart';
import '../widgets/active_order_card.dart';
import '../widgets/promo_section.dart';
import '../widgets/services_section.dart';
import '../widgets/recent_orders.dart';
import '../widgets/safety_tips_section.dart';
import '../widgets/section_header.dart';

/// Customer home screen.
///
/// Single [CustomScrollView] — no nested vertical scrollables.
/// Horizontal [ListView]s inside [SliverToBoxAdapter] widgets scroll on the
/// perpendicular axis and do not conflict with the parent scroll.
///
/// Layout order:
///   1  Greeting header (SafeArea-wrapped, sizes to content)
///   2  Location card
///   3  Hero booking banner
///   4  Quick Actions
///   5  Active Delivery
///   6  Offers & Promotions
///   7  Our Services
///   8  Recent Orders
///   9  Safety Tips
///   10 Need Help?
///   11 Bottom spacing (100 dp — clears floating nav)
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Consumer<HomeProvider>(
        builder: (context, provider, _) {
          // ── Loading skeleton ─────────────────────
          if (provider.isLoading) {
            return SafeArea(child: const HomeShimmer());
          }

          return CustomScrollView(
            physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            slivers: [
              // ── 1. Greeting header ──────────────────────────────────────
              // SliverToBoxAdapter + SafeArea: header sizes to its own content,
              // no phantom expansion like SliverAppBar(expandedHeight).
              SliverToBoxAdapter(
                child: SafeArea(
                  bottom: false,
                  child: const PremiumHeader(),
                ),
              ),

              // ── Thin divider shadow ─────────────────────────────────────
              SliverToBoxAdapter(
                child: Container(
                  height: 1,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.transparent,
                        Colors.black.withValues(
                            alpha: isDark ? 0.15 : 0.04),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),

              // ── 2. Location card ────────────────────────────────────────
              const SliverToBoxAdapter(child: SizedBox(height: 6)),
              const SliverToBoxAdapter(child: LocationCard()),

              // ── 3. Hero booking card ────────────────────────────────────
              const SliverToBoxAdapter(child: SizedBox(height: 6)),
              const SliverToBoxAdapter(child: HeroBookingCard()),

              // ── 4. Quick actions ────────────────────────────────────────
              SliverToBoxAdapter(
                child: SectionHeader(
                  title: 'Quick Actions',
                  actionText: 'See All',
                  onActionPressed: () {},
                ),
              ),
              const SliverToBoxAdapter(child: QuickActionsGrid()),

              // ── 5. Active delivery ──────────────────────────────────────
              SliverToBoxAdapter(
                
                child: SectionHeader(
                  title: 'Active Delivery',
                  actionText: 'All Orders',
                  onActionPressed: () {},
                ),
              ),
              const SliverToBoxAdapter(child: ActiveOrderCard()),

              // ── 6. Offers & promotions ──────────────────────────────────
              SliverToBoxAdapter(
                child: SectionHeader(
                  title: 'Offers & Promotions',
                  actionText: 'View All',
                  onActionPressed: () {},
                ),
              ),
              const SliverToBoxAdapter(child: PromoSection()),

              // ── 7. Our services ─────────────────────────────────────────
              const SliverToBoxAdapter(
                child: SectionHeader(title: 'Our Services'),
              ),
              const SliverToBoxAdapter(child: ServicesSection()),

              // ── 8. Recent orders ────────────────────────────────────────
              SliverToBoxAdapter(
                child: SectionHeader(
                  title: 'Recent Orders',
                  actionText: 'See All',
                  onActionPressed: () {},
                ),
              ),
              const SliverToBoxAdapter(child: RecentOrders()),

              // ── 9. Safety tips ──────────────────────────────────────────
              const SliverToBoxAdapter(
                child: SectionHeader(title: '⚠️  Safety Tips'),
              ),
              const SliverToBoxAdapter(child: SafetyTipsSection()),

              // ── 10. Need help? ──────────────────────────────────────────
              const SliverToBoxAdapter(
                child: SectionHeader(title: 'Need Help?'),
              ),
              const SliverToBoxAdapter(child: _SupportRow()),

              // ── 11. Bottom spacing — clears the floating nav bar ────────
              const SliverToBoxAdapter(child: SizedBox(height: 100)),
            ],
          );
        },
      ),
    );
  }
}

// ── Support row ─────────────────────────────────────────────────────────────────

class _SupportRow extends StatelessWidget {
  const _SupportRow();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMd),
      child: Row(
        children: [
          Expanded(
            child: _SupportCard(
              icon: Icons.chat_rounded,
              label: 'WhatsApp',
              color: const Color(0xFF25D366),
              isDark: isDark,
              theme: theme,
              onTap: () {},
            ),
          ),
          SizedBox(width: AppDimensions.paddingMd),
          Expanded(
            child: _SupportCard(
              icon: Icons.phone_in_talk_rounded,
              label: 'Call Centre',
              color: AppColors.primaryLight,
              isDark: isDark,
              theme: theme,
              onTap: () {},
            ),
          ),
          SizedBox(width: AppDimensions.paddingMd),
          Expanded(
            child: _SupportCard(
              icon: Icons.help_outline_rounded,
              label: 'Help & FAQ',
              color: const Color(0xFF4361EE),
              isDark: isDark,
              theme: theme,
              onTap: () {},
            ),
          ),
        ],
      ),
    );
  }
}

class _SupportCard extends StatefulWidget {
  final IconData icon;
  final String label;
  final Color color;
  final bool isDark;
  final ThemeData theme;
  final VoidCallback onTap;

  const _SupportCard({
    required this.icon,
    required this.label,
    required this.color,
    required this.isDark,
    required this.theme,
    required this.onTap,
  });

  @override
  State<_SupportCard> createState() => _SupportCardState();
}

class _SupportCardState extends State<_SupportCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _pressed ? 0.95 : 1.0,
        duration: const Duration(milliseconds: 110),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 14, horizontal: 8.w),
          decoration: BoxDecoration(
            color: widget.isDark ? const Color(0xFF11223E) : Colors.white,
            borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(
                    alpha: widget.isDark ? 0.22 : 0.05),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40.w,
                height: 40.w,
                decoration: BoxDecoration(
                  color: widget.color.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(widget.icon, color: widget.color, size: 20.sp),
              ),
              const SizedBox(height: 6),
              Text(
                widget.label,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: widget.theme.textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
