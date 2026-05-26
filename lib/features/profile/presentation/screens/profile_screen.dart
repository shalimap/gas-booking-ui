import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../wallet/presentation/screens/wallet_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final bottomInset = MediaQuery.of(context).viewPadding.bottom;

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : const Color(0xFFF5F7FA),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
        slivers: [
          // ── 1. Gradient Header SliverAppBar ────────────────────────────
          SliverAppBar(
            expandedHeight: 200.h,
            pinned: true,
            stretch: true,
            backgroundColor: AppColors.navy,
            systemOverlayStyle: SystemUiOverlayStyle.light,
            automaticallyImplyLeading: false,
            flexibleSpace: FlexibleSpaceBar(
              stretchModes: const [StretchMode.zoomBackground],
              background: _ProfileHeroHeader(isDark: isDark, theme: theme),
            ),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(0),
              child: Container(
                height: 22.h,
                decoration: BoxDecoration(
                  color: isDark ? AppColors.backgroundDark : const Color(0xFFF5F7FA),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(22.r)),
                ),
              ),
            ),
          ),

          // ── 2. Stats Row ─────────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 12.h),
              child: _StatsRow(isDark: isDark, theme: theme),
            ),
          ),

          // ── 3. Wallet & Rewards ───────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: _WalletRewardsRow(isDark: isDark),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 14.h)),

          // ── 4. Account Section ────────────────────────────────────────
          SliverToBoxAdapter(
            child: _SectionLabel(label: 'Account', isDark: isDark),
          ),
          SliverToBoxAdapter(
            child: _OptionsCard(
              isDark: isDark,
              theme: theme,
              items: const [
                _OptionData(icon: Icons.person_outline_rounded, label: 'Personal Information', sub: 'Name, email & ID'),
                _OptionData(icon: Icons.receipt_long_rounded, label: 'Order History', sub: 'Track & reorder deliveries'),
                _OptionData(icon: Icons.card_membership_rounded, label: 'Subscription Plans', sub: 'Monthly auto-fill packages'),
              ],
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 14.h)),

          // ── 5. Delivery Section ───────────────────────────────────────
          SliverToBoxAdapter(
            child: _SectionLabel(label: 'Delivery', isDark: isDark),
          ),
          SliverToBoxAdapter(
            child: _OptionsCard(
              isDark: isDark,
              theme: theme,
              items: const [
                _OptionData(icon: Icons.location_on_outlined, label: 'Saved Addresses', sub: 'Dubai Marina, Abu Dhabi'),
                _OptionData(icon: Icons.payment_rounded, label: 'Payment Methods', sub: 'Visa *4582, Apple Pay'),
              ],
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 14.h)),

          // ── 6. Preferences Section ────────────────────────────────────
          SliverToBoxAdapter(
            child: _SectionLabel(label: 'Preferences', isDark: isDark),
          ),
          SliverToBoxAdapter(
            child: _OptionsCard(
              isDark: isDark,
              theme: theme,
              items: const [
                _OptionData(icon: Icons.notifications_none_rounded, label: 'Notifications', sub: 'Order alerts & promos'),
                _OptionData(icon: Icons.language_rounded, label: 'Language & Region', sub: 'English · UAE'),
                _OptionData(icon: Icons.dark_mode_outlined, label: 'Appearance', sub: 'Dark mode, theme'),
              ],
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 14.h)),

          // ── 7. Security Section ───────────────────────────────────────
          SliverToBoxAdapter(
            child: _SectionLabel(label: 'Security', isDark: isDark),
          ),
          SliverToBoxAdapter(
            child: _OptionsCard(
              isDark: isDark,
              theme: theme,
              items: const [
                _OptionData(icon: Icons.security_rounded, label: 'Security & Privacy', sub: 'Face ID, passcode'),
                _OptionData(icon: Icons.help_outline_rounded, label: 'Help & Support', sub: 'Chat, call, FAQ'),
                _OptionData(icon: Icons.info_outline_rounded, label: 'About App', sub: 'Version 1.0.0'),
              ],
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 14.h)),

          // ── 8. Logout ─────────────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: _LogoutButton(),
            ),
          ),

          // ── Bottom safe spacing ───────────────────────────────────────
          SliverToBoxAdapter(child: SizedBox(height: 100.h + bottomInset)),
        ],
      ),
    );
  }
}

// ── Hero Header ──────────────────────────────────────────────────────────────

class _ProfileHeroHeader extends StatelessWidget {
  final bool isDark;
  final ThemeData theme;
  const _ProfileHeroHeader({required this.isDark, required this.theme});

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.of(context).viewPadding.top;
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF0D1F3C), Color(0xFF1A3560), Color(0xFF0D1F3C)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          // Decorative circles
          Positioned(
            right: -30,
            top: -20,
            child: Container(
              width: 160.w,
              height: 160.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primaryLight.withValues(alpha: 0.07),
              ),
            ),
          ),
          Positioned(
            left: -40,
            bottom: 20,
            child: Container(
              width: 120.w,
              height: 120.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primaryLight.withValues(alpha: 0.05),
              ),
            ),
          ),

          // Header content
          Padding(
            padding: EdgeInsets.fromLTRB(20.w, topInset + 12.h, 20.w, 28.h),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Top bar
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'My Profile',
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.5,
                      ),
                    ),
                    Row(
                      children: [
                        _HeaderBtn(icon: Icons.notifications_none_rounded),
                        SizedBox(width: 8.w),
                        _HeaderBtn(icon: Icons.settings_outlined),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 16.h),

                // Avatar + info row
                Row(
                  children: [
                    // Gold-rimmed avatar
                    Container(
                      padding: const EdgeInsets.all(3),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: AppColors.primaryGradient,
                      ),
                      child: CircleAvatar(
                        radius: 36.r,
                        backgroundColor: AppColors.navy,
                        child: Text(
                          'FA',
                          style: TextStyle(
                            color: AppColors.primaryLight,
                            fontWeight: FontWeight.w900,
                            fontSize: 20.sp,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 14.w),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  'Faisal Al-Rashidi',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w900,
                                    fontSize: 18.sp,
                                    letterSpacing: -0.3,
                                  ),
                                ),
                              ),
                              SizedBox(width: 6.w),
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2),
                                decoration: BoxDecoration(
                                  gradient: AppColors.primaryGradient,
                                  borderRadius: BorderRadius.circular(100),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.verified_user_rounded, color: Colors.white, size: 9.sp),
                                    SizedBox(width: 2.w),
                                    Text('Verified', style: TextStyle(color: Colors.white, fontSize: 8.sp, fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 4.h),
                          Text('+971 50 123 4567', style: TextStyle(color: Colors.white70, fontSize: 13.sp)),
                          SizedBox(height: 2.h),
                          Text('faisal@gasuae.ae', style: TextStyle(color: Colors.white54, fontSize: 11.sp)),
                        ],
                      ),
                    ),

                    // Edit icon
                    GestureDetector(
                      onTap: () {},
                      child: Container(
                        width: 36.w,
                        height: 36.w,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white24),
                        ),
                        child: Icon(Icons.edit_outlined, color: AppColors.primaryLight, size: 16.sp),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderBtn extends StatelessWidget {
  final IconData icon;
  const _HeaderBtn({required this.icon});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: 36.w,
        height: 36.w,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.1),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white12),
        ),
        child: Icon(icon, color: Colors.white70, size: 18.sp),
      ),
    );
  }
}

// ── Stats Row ─────────────────────────────────────────────────────────────────

class _StatsRow extends StatelessWidget {
  final bool isDark;
  final ThemeData theme;
  const _StatsRow({required this.isDark, required this.theme});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 8.w),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : Colors.white,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          _StatItem(value: '24', label: 'Orders', icon: Icons.propane_outlined, isDark: isDark),
          _StatDivider(isDark: isDark),
          _StatItem(
            value: 'AED 245',
            label: 'Wallet',
            icon: Icons.account_balance_wallet_outlined,
            isDark: isDark,
            onTap: () {
              Navigator.of(context, rootNavigator: true).push(
                MaterialPageRoute(
                  builder: (context) => const WalletScreen(isStandalone: true),
                ),
              );
            },
          ),
          _StatDivider(isDark: isDark),
          _StatItem(value: '1,250', label: 'Points', icon: Icons.stars_rounded, isDark: isDark),
          _StatDivider(isDark: isDark),
          _StatItem(value: '4.9★', label: 'Rating', icon: Icons.star_outline_rounded, isDark: isDark),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;
  final bool isDark;
  final VoidCallback? onTap;
  const _StatItem({
    required this.value,
    required this.label,
    required this.icon,
    required this.isDark,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: AppColors.primaryLight, size: 18.sp),
            SizedBox(height: 4.h),
            Text(value, style: TextStyle(fontWeight: FontWeight.w800, fontSize: 12.sp, color: isDark ? Colors.white : AppColors.navy)),
            SizedBox(height: 2.h),
            Text(label, style: TextStyle(fontSize: 9.sp, color: isDark ? Colors.white54 : Colors.black45)),
          ],
        ),
      ),
    );
  }
}

class _StatDivider extends StatelessWidget {
  final bool isDark;
  const _StatDivider({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 32.h,
      color: isDark ? Colors.white12 : Colors.black12,
    );
  }
}

// ── Wallet & Rewards Row ──────────────────────────────────────────────────────

class _WalletRewardsRow extends StatelessWidget {
  final bool isDark;
  const _WalletRewardsRow({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () {
              Navigator.of(context, rootNavigator: true).push(
                MaterialPageRoute(
                  builder: (context) => const WalletScreen(isStandalone: true),
                ),
              );
            },
            child: Container(
              padding: EdgeInsets.all(14.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
                gradient: const LinearGradient(
                  colors: [Color(0xFF0D1F3C), Color(0xFF19325B)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [BoxShadow(color: const Color(0xFF0D1F3C).withValues(alpha: 0.2), blurRadius: 10, offset: const Offset(0, 5))],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Wallet', style: TextStyle(color: Colors.white70, fontSize: 11.sp, fontWeight: FontWeight.bold)),
                      Icon(Icons.account_balance_wallet_rounded, color: AppColors.primaryLight, size: 16.sp),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  Text('AED 245', style: TextStyle(color: Colors.white, fontSize: 18.sp, fontWeight: FontWeight.w900)),
                  SizedBox(height: 3.h),
                  Text('Tap to top up', style: TextStyle(color: AppColors.primaryLight.withValues(alpha: 0.7), fontSize: 9.sp, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: GestureDetector(
            onTap: () {},
            child: Container(
              padding: EdgeInsets.all(14.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
                gradient: const LinearGradient(
                  colors: [Color(0xFFC9A84C), Color(0xFFE4C978)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [BoxShadow(color: const Color(0xFFC9A84C).withValues(alpha: 0.25), blurRadius: 10, offset: const Offset(0, 5))],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Rewards', style: TextStyle(color: const Color(0xFF5A440D), fontSize: 11.sp, fontWeight: FontWeight.bold)),
                      Icon(Icons.stars_rounded, color: AppColors.navy, size: 16.sp),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  Text('1,250 pts', style: TextStyle(color: AppColors.navy, fontSize: 18.sp, fontWeight: FontWeight.w900)),
                  SizedBox(height: 3.h),
                  Text('Redeem rewards', style: TextStyle(color: const Color(0xFF7A601E), fontSize: 9.sp, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ── Section label ─────────────────────────────────────────────────────────────

class _SectionLabel extends StatelessWidget {
  final String label;
  final bool isDark;
  const _SectionLabel({required this.label, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 4.h, 20.w, 6.h),
      child: Text(
        label.toUpperCase(),
        style: TextStyle(
          fontSize: 10.sp,
          fontWeight: FontWeight.w800,
          letterSpacing: 1.2,
          color: isDark ? Colors.white38 : Colors.black38,
        ),
      ),
    );
  }
}

// ── Options Card ──────────────────────────────────────────────────────────────

class _OptionData {
  final IconData icon;
  final String label;
  final String sub;
  const _OptionData({required this.icon, required this.label, required this.sub});
}

class _OptionsCard extends StatelessWidget {
  final bool isDark;
  final ThemeData theme;
  final List<_OptionData> items;
  const _OptionsCard({required this.isDark, required this.theme, required this.items});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? AppColors.surfaceDark : Colors.white,
          borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.04),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (int i = 0; i < items.length; i++) ...[
                if (i > 0)
                  Divider(
                    height: 1,
                    thickness: 0.8,
                    color: isDark
                        ? Colors.white.withValues(alpha: 0.05)
                        : Colors.black.withValues(alpha: 0.05),
                  ),
                InkWell(
                  onTap: () {},
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 13.h),
                    child: Row(
                      children: [
                        Container(
                          width: 36.w,
                          height: 36.w,
                          decoration: BoxDecoration(
                            color: isDark
                                ? AppColors.primaryLight.withValues(alpha: 0.08)
                                : AppColors.navy.withValues(alpha: 0.05),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            items[i].icon,
                            color: isDark ? AppColors.primaryDark : AppColors.navy,
                            size: 17.sp,
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                items[i].label,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13.sp,
                                  color: isDark ? Colors.white : AppColors.navy,
                                ),
                              ),
                              SizedBox(height: 2.h),
                              Text(
                                items[i].sub,
                                style: TextStyle(
                                  fontSize: 11.sp,
                                  color: isDark ? Colors.white54 : Colors.black45,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.chevron_right_rounded,
                          color: AppColors.primaryLight,
                          size: 18.sp,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

// ── Logout Button ─────────────────────────────────────────────────────────────

class _LogoutButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: () {},
        icon: const Icon(Icons.logout_rounded, color: Colors.redAccent, size: 18),
        label: const Text('Log Out', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: Colors.redAccent, width: 1.5),
          padding: EdgeInsets.symmetric(vertical: 14.h),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppDimensions.radiusLg)),
        ),
      ),
    );
  }
}
