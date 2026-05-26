import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../data/models/orders_mock_data.dart';

// ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
//  Orders Screen
// ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  final _searchController = TextEditingController();
  String _query = '';
  int _selectedFilter = 0; // 0=All 1=Active 2=Delivered 3=Cancelled

  static const _filterLabels = ['All', 'Active', 'Delivered', 'Cancelled'];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // ── Filtering ─────────────────────────────────────────────────────────────

  List<OrderModel> get _filtered {
    var list = OrdersMockData.allOrders.toList();

    switch (_selectedFilter) {
      case 1:
        list = list.where((o) => o.isActive).toList();
      case 2:
        list = list.where((o) => o.status == OrderStatus.delivered).toList();
      case 3:
        list = list.where((o) => o.status == OrderStatus.cancelled).toList();
    }

    if (_query.isNotEmpty) {
      final q = _query.toLowerCase();
      list = list
          .where((o) =>
              o.id.toLowerCase().contains(q) ||
              o.cylinderType.toLowerCase().contains(q) ||
              o.city.toLowerCase().contains(q) ||
              o.address.toLowerCase().contains(q) ||
              o.status.label.toLowerCase().contains(q))
          .toList();
    }

    return list;
  }

  List<OrderModel> get _active => _filtered.where((o) => o.isActive).toList();
  List<OrderModel> get _past => _filtered.where((o) => !o.isActive).toList();
  bool get _isEmpty => _active.isEmpty && _past.isEmpty;

  void _openDetails(OrderModel order) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _OrderDetailsSheet(order: order),
    );
  }

  // ── Build ─────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final active = _active;
    final past = _past;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          // ── 1. Header ────────────────────────────────────────────────
          SliverToBoxAdapter(
            child: SafeArea(
              bottom: false,
              child: _OrdersHeader(isDark: isDark, theme: theme),
            ),
          ),

          // ── 2. Search bar ────────────────────────────────────────────
          SliverToBoxAdapter(
            child: _SearchBar(
              controller: _searchController,
              isDark: isDark,
              onChanged: (v) => setState(() => _query = v),
            ),
          ),

          // ── 3. Filter chips ──────────────────────────────────────────
          SliverToBoxAdapter(
            child: _FilterChipsRow(
              filters: _filterLabels,
              selected: _selectedFilter,
              isDark: isDark,
              onSelected: (i) => setState(() => _selectedFilter = i),
            ),
          ),

          // ── Content ──────────────────────────────────────────────────
          if (_isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: _EmptyState(isDark: isDark, theme: theme),
            )
          else ...[
            // ── 4. Active deliveries ──────────────────────────────────
            if (active.isNotEmpty) ...[
              SliverToBoxAdapter(
                child: _SectionLabel(
                  title: 'Active Deliveries',
                  count: active.length,
                  isDark: isDark,
                  theme: theme,
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      for (int i = 0; i < active.length; i++) ...[
                        _ActiveOrderCard(
                          order: active[i],
                          index: i,
                          isDark: isDark,
                          theme: theme,
                          onTap: () => _openDetails(active[i]),
                        ),
                        if (i < active.length - 1) const SizedBox(height: 16),
                      ],
                    ],
                  ),
                ),
              ),
            ],

            // ── 5. Order history ──────────────────────────────────────
            if (past.isNotEmpty) ...[
              SliverToBoxAdapter(
                child: _SectionLabel(
                  title: 'Order History',
                  count: past.length,
                  isDark: isDark,
                  theme: theme,
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      for (int i = 0; i < past.length; i++) ...[
                        _PastOrderTile(
                          order: past[i],
                          index: i,
                          isDark: isDark,
                          theme: theme,
                          onTap: () => _openDetails(past[i]),
                        ),
                        if (i < past.length - 1) const SizedBox(height: 10),
                      ],
                    ],
                  ),
                ),
              ),
            ],

            const SliverToBoxAdapter(child: SizedBox(height: 120)),
          ],
        ],
      ),
    );
  }
}

// ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
//  Header
// ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

class _OrdersHeader extends StatelessWidget {
  final bool isDark;
  final ThemeData theme;
  const _OrdersHeader({required this.isDark, required this.theme});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: theme.scaffoldBackgroundColor,
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'My Orders',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Track all your gas bookings',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight,
                  ),
                ),
              ],
            ),
          ),
          _HeaderIconButton(
            icon: Icons.notifications_outlined,
            isDark: isDark,
            badge: true,
            onTap: () {},
          ),
          const SizedBox(width: 10),
          _HeaderIconButton(
            icon: Icons.tune_rounded,
            isDark: isDark,
            badge: false,
            onTap: () {},
          ),
        ],
      ),
    )
        .animate()
        .fade(duration: 300.ms)
        .slideY(begin: -0.04, end: 0, duration: 300.ms, curve: Curves.easeOut);
  }
}

class _HeaderIconButton extends StatelessWidget {
  final IconData icon;
  final bool isDark;
  final bool badge;
  final VoidCallback onTap;
  const _HeaderIconButton({
    required this.icon,
    required this.isDark,
    required this.badge,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.06),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Icon(icon, size: 20.sp,
                color: isDark ? Colors.white70 : AppColors.textPrimaryLight),
          ),
          if (badge)
            Positioned(
              right: 6.w,
              top: 6.w,
              child: Container(
                width: 8.w,
                height: 8.w,
                decoration: BoxDecoration(
                  color: AppColors.error,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isDark ? AppColors.surfaceDark : Colors.white,
                    width: 1.5,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
//  Search Bar
// ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

class _SearchBar extends StatelessWidget {
  final TextEditingController controller;
  final bool isDark;
  final ValueChanged<String> onChanged;
  const _SearchBar({
    required this.controller,
    required this.isDark,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
          borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
          border: Border.all(
            color: isDark
                ? Colors.white10
                : Colors.black.withValues(alpha: 0.07),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.04),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: TextField(
          controller: controller,
          onChanged: onChanged,
          style: theme.textTheme.bodyMedium,
          decoration: InputDecoration(
            hintText: 'Search by order ID, cylinder, city...',
            hintStyle: theme.textTheme.bodyMedium?.copyWith(
              color: isDark ? Colors.white38 : Colors.black38,
            ),
            prefixIcon: Icon(Icons.search_rounded,
                color: isDark ? Colors.white38 : Colors.black38,
                size: 20.sp),
            suffixIcon: controller.text.isNotEmpty
                ? GestureDetector(
                    onTap: () {
                      controller.clear();
                      onChanged('');
                    },
                    child: Icon(Icons.close_rounded,
                        color: isDark ? Colors.white38 : Colors.black38,
                        size: 18.sp),
                  )
                : null,
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: 14),
          ),
        ),
      ),
    )
        .animate()
        .fade(delay: 60.ms, duration: 300.ms)
        .slideY(begin: 0.03, end: 0, duration: 300.ms);
  }
}

// ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
//  Filter Chips
// ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

class _FilterChipsRow extends StatelessWidget {
  final List<String> filters;
  final int selected;
  final bool isDark;
  final ValueChanged<int> onSelected;
  const _FilterChipsRow({
    required this.filters,
    required this.selected,
    required this.isDark,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        itemCount: filters.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (_, i) => _FilterChip(
          label: filters[i],
          isSelected: selected == i,
          isDark: isDark,
          onTap: () => onSelected(i),
        ),
      ),
    )
        .animate()
        .fade(delay: 80.ms, duration: 300.ms)
        .slideX(begin: 0.03, end: 0, duration: 300.ms);
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final bool isDark;
  final VoidCallback onTap;
  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primaryLight
              : (isDark ? AppColors.surfaceDark : Colors.white),
          borderRadius: BorderRadius.circular(AppDimensions.radiusRound),
          border: isSelected
              ? null
              : Border.all(
                  color: isDark
                      ? Colors.white12
                      : Colors.black.withValues(alpha: 0.08),
                ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColors.primaryLight.withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ]
              : null,
        ),
        child: Text(
          label,
          style: theme.textTheme.labelMedium?.copyWith(
            color: isSelected
                ? Colors.white
                : (isDark ? Colors.white60 : Colors.black54),
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

// ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
//  Section Label
// ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

class _SectionLabel extends StatelessWidget {
  final String title;
  final int count;
  final bool isDark;
  final ThemeData theme;
  const _SectionLabel({
    required this.title,
    required this.count,
    required this.isDark,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
      child: Row(
        children: [
          Container(
            width: 3,
            height: 18,
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            title,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
              letterSpacing: -0.3,
              color: isDark ? Colors.white : const Color(0xFF1A1F36),
            ),
          ),
          const SizedBox(width: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
            decoration: BoxDecoration(
              color: AppColors.primaryLight.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(AppDimensions.radiusRound),
            ),
            child: Text(
              '$count',
              style: theme.textTheme.labelSmall?.copyWith(
                color: AppColors.primaryLight,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
//  Active Order Tracking Card
// ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

class _ActiveOrderCard extends StatefulWidget {
  final OrderModel order;
  final int index;
  final bool isDark;
  final ThemeData theme;
  final VoidCallback onTap;
  const _ActiveOrderCard({
    required this.order,
    required this.index,
    required this.isDark,
    required this.theme,
    required this.onTap,
  });

  @override
  State<_ActiveOrderCard> createState() => _ActiveOrderCardState();
}

class _ActiveOrderCardState extends State<_ActiveOrderCard> {
  bool _pressed = false;

  static const _steps = ['Confirmed', 'Packed', 'On Way', 'Delivered'];

  @override
  Widget build(BuildContext context) {
    final o = widget.order;
    final isDark = widget.isDark;
    final theme = widget.theme;

    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _pressed ? 0.98 : 1.0,
        duration: const Duration(milliseconds: 120),
        child: Container(
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF11223E) : Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.07),
                blurRadius: 20,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Gold gradient header ──────────────────────────────────
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFC9A84C), Color(0xFFE4C978)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(24),
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.local_shipping_rounded,
                        color: Colors.white, size: 18),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Order  #${o.id}',
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    // Status badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.25),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        o.status.label,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    if (o.eta != null) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                              color: Colors.white.withValues(alpha: 0.4)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.schedule_rounded,
                                color: Colors.white, size: 11),
                            const SizedBox(width: 3),
                            Text(
                              o.eta!,
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── Cylinder + address ──────────────────────────────
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 44.w,
                          height: 44.w,
                          decoration: BoxDecoration(
                            color: AppColors.primaryLight.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(Icons.propane_outlined,
                              color: AppColors.primaryLight, size: 22.sp),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${o.cylinderType}  •  ${o.cylinderWeight}',
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Row(
                                children: [
                                  Icon(Icons.location_on_rounded,
                                      size: 13.sp,
                                      color: isDark
                                          ? Colors.white38
                                          : Colors.black38),
                                  const SizedBox(width: 3),
                                  Expanded(
                                    child: Text(
                                      o.address,
                                      overflow: TextOverflow.ellipsis,
                                      style: theme.textTheme.bodySmall?.copyWith(
                                        color: isDark
                                            ? Colors.white54
                                            : Colors.black45,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 2),
                              Row(
                                children: [
                                  Icon(Icons.access_time_rounded,
                                      size: 12.sp,
                                      color: isDark
                                          ? Colors.white38
                                          : Colors.black38),
                                  const SizedBox(width: 3),
                                  Text(
                                    'Ordered at ${o.time}',
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: isDark
                                          ? Colors.white38
                                          : Colors.black38,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Text(
                          'AED ${o.price.toStringAsFixed(0)}',
                          style: theme.textTheme.titleSmall?.copyWith(
                            color: AppColors.primaryLight,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // ── Step progress ───────────────────────────────────
                    _OrderStepProgress(
                      steps: _steps,
                      currentStep: o.status.stepIndex,
                      isDark: isDark,
                    ),

                    const SizedBox(height: 10),

                    // ── Progress bar ────────────────────────────────────
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: o.status.progress,
                        minHeight: 5,
                        backgroundColor: isDark
                            ? Colors.white12
                            : Colors.black.withValues(alpha: 0.08),
                        valueColor: const AlwaysStoppedAnimation(
                            AppColors.primaryLight),
                      ),
                    ),

                    const SizedBox(height: 14),

                    // ── Driver info ─────────────────────────────────────
                    if (o.riderName != null) ...[
                      Row(
                        children: [
                          Container(
                            width: 40.w,
                            height: 40.w,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                  color: AppColors.primaryLight, width: 2),
                            ),
                            child: CircleAvatar(
                              backgroundColor:
                                  AppColors.primaryLight.withValues(alpha: 0.15),
                              child: Text(
                                o.riderName!.substring(0, 1),
                                style: theme.textTheme.titleSmall?.copyWith(
                                  color: AppColors.primaryLight,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  o.riderName!,
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Row(
                                  children: [
                                    const Icon(Icons.star_rounded,
                                        size: 13,
                                        color: Color(0xFFF59E0B)),
                                    const SizedBox(width: 3),
                                    Text(
                                      '${o.riderRating}  •  Delivery Rider',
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
                          _RoundIconButton(
                            icon: Icons.phone_rounded,
                            color: AppColors.success,
                            onTap: () {},
                          ),
                          const SizedBox(width: 8),
                          _RoundIconButton(
                            icon: Icons.chat_rounded,
                            color: AppColors.primaryLight,
                            onTap: () {},
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                    ],

                    // ── Track Live button ───────────────────────────────
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.my_location_rounded, size: 16),
                        label: const Text('Track Live on Map'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0D1F3C),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          elevation: 0,
                          textStyle: theme.textTheme.labelLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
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
        .fade(delay: (100 * widget.index).ms, duration: 400.ms)
        .slideY(
            begin: 0.05, end: 0, duration: 400.ms, curve: Curves.easeOut);
  }
}

// ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
//  Step Progress Indicator
// ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

class _OrderStepProgress extends StatelessWidget {
  final List<String> steps;
  final int currentStep;
  final bool isDark;
  const _OrderStepProgress({
    required this.steps,
    required this.currentStep,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final inactive = isDark ? Colors.white12 : Colors.black12;

    return Row(
      children: List.generate(steps.length, (i) {
        final isDone = i < currentStep;
        final isActive = i == currentStep;
        final isLast = i == steps.length - 1;

        return Expanded(
          child: Row(
            children: [
              Tooltip(
                message: steps[i],
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: isActive ? 26.w : 18.w,
                  height: isActive ? 26.w : 18.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: (isDone || isActive)
                        ? AppColors.primaryLight
                        : inactive,
                    boxShadow: isActive
                        ? [
                            BoxShadow(
                              color: AppColors.primaryLight.withValues(
                                  alpha: 0.4),
                              blurRadius: 8,
                              spreadRadius: 1,
                            ),
                          ]
                        : null,
                  ),
                  child: Icon(
                    isDone ? Icons.check_rounded : Icons.circle,
                    color: (isDone || isActive)
                        ? Colors.white
                        : Colors.transparent,
                    size: isActive ? 13.sp : 9.sp,
                  ),
                ),
              ),
              if (!isLast)
                Expanded(
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    height: 2,
                    decoration: BoxDecoration(
                      color: isDone ? AppColors.primaryLight : inactive,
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

// ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
//  Past Order Tile
// ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

class _PastOrderTile extends StatefulWidget {
  final OrderModel order;
  final int index;
  final bool isDark;
  final ThemeData theme;
  final VoidCallback onTap;
  const _PastOrderTile({
    required this.order,
    required this.index,
    required this.isDark,
    required this.theme,
    required this.onTap,
  });

  @override
  State<_PastOrderTile> createState() => _PastOrderTileState();
}

class _PastOrderTileState extends State<_PastOrderTile> {
  bool _reordering = false;

  @override
  Widget build(BuildContext context) {
    final o = widget.order;
    final isDark = widget.isDark;
    final theme = widget.theme;
    final isCancelled = o.status == OrderStatus.cancelled;

    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF11223E) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.22 : 0.05),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            // Cylinder icon
            Container(
              width: 44.w,
              height: 44.w,
              decoration: BoxDecoration(
                color: isCancelled
                    ? AppColors.error.withValues(alpha: 0.1)
                    : AppColors.primaryLight.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.propane_outlined,
                color: isCancelled ? AppColors.error : AppColors.primaryLight,
                size: 22.sp,
              ),
            ),

            const SizedBox(width: 12),

            // Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${o.cylinderType}  ${o.cylinderWeight}',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Row(
                    children: [
                      Text(
                        o.date,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: isDark ? Colors.white38 : Colors.black38,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: Container(
                          width: 3,
                          height: 3,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isDark ? Colors.white24 : Colors.black26,
                          ),
                        ),
                      ),
                      Text(
                        'AED ${o.price.toStringAsFixed(0)}',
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

            // Status + reorder
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: o.status.color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    o.status.label,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: o.status.color,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                if (!isCancelled) ...[
                  const SizedBox(height: 6),
                  GestureDetector(
                    onTap: () async {
                      setState(() => _reordering = true);
                      await Future.delayed(const Duration(milliseconds: 800));
                      if (mounted) setState(() => _reordering = false);
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: _reordering
                            ? AppColors.primaryLight
                            : AppColors.primaryLight.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (_reordering)
                            SizedBox(
                              width: 10.w,
                              height: 10.w,
                              child: const CircularProgressIndicator(
                                  strokeWidth: 1.5, color: Colors.white),
                            )
                          else
                            Icon(Icons.refresh_rounded,
                                size: 12.sp, color: AppColors.primaryLight),
                          const SizedBox(width: 4),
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
              ],
            ),
          ],
        ),
      ),
    )
        .animate()
        .fade(delay: (50 * widget.index).ms, duration: 350.ms)
        .slideX(begin: 0.04, end: 0, duration: 350.ms, curve: Curves.easeOut);
  }
}

// ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
//  Empty State
// ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

class _EmptyState extends StatelessWidget {
  final bool isDark;
  final ThemeData theme;
  const _EmptyState({required this.isDark, required this.theme});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Illustration rings
        Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 130.w,
              height: 130.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primaryLight.withValues(alpha: 0.06),
              ),
            ),
            Container(
              width: 90.w,
              height: 90.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primaryLight.withValues(alpha: 0.10),
              ),
            ),
            Container(
              width: 68.w,
              height: 68.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  colors: [Color(0xFFC9A84C), Color(0xFFE4C978)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primaryLight.withValues(alpha: 0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Icon(Icons.receipt_long_rounded,
                  color: Colors.white, size: 32.sp),
            ),
          ],
        ),

        const SizedBox(height: 28),

        Text(
          'No Orders Yet',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: -0.4,
          ),
        ),

        const SizedBox(height: 8),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 48),
          child: Text(
            'Book your first gas delivery easily\nand your orders will appear here.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight,
              height: 1.5,
            ),
          ),
        ),

        const SizedBox(height: 28),

        ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.add_shopping_cart_rounded, size: 18),
          label: const Text('Book Now'),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryLight,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            elevation: 0,
          ),
        ),
      ],
    )
        .animate()
        .fade(duration: 500.ms)
        .slideY(begin: 0.06, end: 0, duration: 500.ms, curve: Curves.easeOut);
  }
}

// ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
//  Shared: Round Icon Button
// ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

class _RoundIconButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  const _RoundIconButton({
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36.w,
        height: 36.w,
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: color, size: 17.sp),
      ),
    );
  }
}

// ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
//  Order Details Bottom Sheet
// ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

class _OrderDetailsSheet extends StatefulWidget {
  final OrderModel order;
  const _OrderDetailsSheet({required this.order});

  @override
  State<_OrderDetailsSheet> createState() => _OrderDetailsSheetState();
}

class _OrderDetailsSheetState extends State<_OrderDetailsSheet> {
  bool _reordering = false;

  static const _timelineSteps = [
    _TimelineStep('Order Confirmed', Icons.check_circle_outline_rounded),
    _TimelineStep('Being Packed', Icons.inventory_2_outlined),
    _TimelineStep('Out for Delivery', Icons.local_shipping_outlined),
    _TimelineStep('Delivered', Icons.home_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final o = widget.order;
    final surface = isDark ? const Color(0xFF0D1A2E) : Colors.white;
    final divider =
        isDark ? Colors.white.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.06);

    return Container(
      height: MediaQuery.of(context).size.height * 0.88,
      decoration: BoxDecoration(
        color: surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          // Handle
          Center(
            child: Container(
              margin: const EdgeInsets.only(top: 12, bottom: 4),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: isDark ? Colors.white24 : Colors.black12,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),

          // Sheet header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Order Details',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      '#${o.id}  •  ${o.date}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: isDark ? Colors.white38 : Colors.black38,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: o.status.color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    o.status.label,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: o.status.color,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: isDark
                          ? Colors.white12
                          : Colors.black.withValues(alpha: 0.07),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.close_rounded, size: 16.sp),
                  ),
                ),
              ],
            ),
          ),

          Divider(height: 1, color: divider),

          // Scrollable body
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              children: [
                _buildTimeline(theme, isDark, o),
                const SizedBox(height: 20),
                Divider(height: 1, color: divider),
                const SizedBox(height: 16),
                _buildInfoRow(theme, isDark,
                    icon: Icons.propane_outlined,
                    iconColor: AppColors.primaryLight,
                    title: 'Item',
                    value: '${o.cylinderType}  •  ${o.cylinderWeight}'),
                const SizedBox(height: 12),
                _buildInfoRow(theme, isDark,
                    icon: Icons.location_on_rounded,
                    iconColor: AppColors.error,
                    title: 'Delivery Address',
                    value: '${o.address}, ${o.city}'),
                const SizedBox(height: 12),
                if (o.riderName != null) ...[
                  _buildRiderRow(theme, isDark, o),
                  const SizedBox(height: 12),
                ],
                _buildInfoRow(theme, isDark,
                    icon: Icons.payment_rounded,
                    iconColor: const Color(0xFF4361EE),
                    title: 'Payment Method',
                    value: o.paymentMethod),
                const SizedBox(height: 20),
                Divider(height: 1, color: divider),
                const SizedBox(height: 16),
                _buildInvoice(theme, isDark, o),
                const SizedBox(height: 8),
              ],
            ),
          ),

          // Bottom actions
          Container(
            padding: EdgeInsets.fromLTRB(
              20,
              12,
              20,
              MediaQuery.of(context).padding.bottom + 16,
            ),
            decoration: BoxDecoration(
              color: surface,
              border: Border(top: BorderSide(color: divider)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () async {
                      setState(() => _reordering = true);
                      await Future.delayed(const Duration(milliseconds: 800));
                      if (mounted) {
                        setState(() => _reordering = false);
                        if (context.mounted) Navigator.pop(context);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryLight,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                      elevation: 0,
                    ),
                    child: _reordering
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                                strokeWidth: 2, color: Colors.white),
                          )
                        : Text(
                            'Reorder',
                            style: theme.textTheme.labelLarge?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ),
                const SizedBox(width: 12),
                OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.download_rounded, size: 16),
                  label: const Text('Invoice'),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.primaryLight),
                    foregroundColor: AppColors.primaryLight,
                    padding: const EdgeInsets.symmetric(
                        vertical: 14, horizontal: 18),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Timeline ───────────────────────────────────────────────────────────────

  Widget _buildTimeline(ThemeData theme, bool isDark, OrderModel o) {
    final doneUpTo = o.status == OrderStatus.delivered
        ? 4
        : o.status == OrderStatus.cancelled
            ? 0
            : o.status.stepIndex + 1;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Order Timeline',
          style:
              theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 14),
        ...List.generate(_timelineSteps.length, (i) {
          final isDone = i < doneUpTo;
          final isActive =
              i == doneUpTo - 1 && o.status != OrderStatus.delivered;
          final isLast = i == _timelineSteps.length - 1;
          final stepColor = (isDone || isActive)
              ? AppColors.primaryLight
              : (isDark ? Colors.white.withValues(alpha: 0.20) : Colors.black12);

          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: (isDone || isActive)
                          ? stepColor
                          : stepColor.withValues(alpha: 0.12),
                      border: (isDone || isActive)
                          ? null
                          : Border.all(
                              color: isDark ? Colors.white.withValues(alpha: 0.20) : Colors.black12),
                    ),
                    child: Icon(
                      _timelineSteps[i].icon,
                      color: (isDone || isActive)
                          ? Colors.white
                          : (isDark ? Colors.white30 : Colors.black26),
                      size: 15.sp,
                    ),
                  ),
                  if (!isLast)
                    Container(
                      width: 2,
                      height: 32,
                      color: isDone
                          ? AppColors.primaryLight
                          : (isDark ? Colors.white12 : Colors.black.withValues(alpha: 0.08)),
                    ),
                ],
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 5, bottom: 32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _timelineSteps[i].label,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: (isDone || isActive)
                              ? null
                              : (isDark ? Colors.white38 : Colors.black38),
                        ),
                      ),
                      if (isDone || isActive)
                        Text(
                          i == 0
                              ? '${o.date}, ${o.time}'
                              : i == 1
                                  ? 'Package prepared at warehouse'
                                  : i == 2
                                      ? 'En route — ETA: ${o.eta ?? "—"}'
                                      : 'Successfully delivered',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: isDark ? Colors.white54 : Colors.black45,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          );
        }),
      ],
    );
  }

  // ── Info row ───────────────────────────────────────────────────────────────

  Widget _buildInfoRow(
    ThemeData theme,
    bool isDark, {
    required IconData icon,
    required Color iconColor,
    required String title,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: iconColor.withValues(alpha: 0.10),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: iconColor, size: 17.sp),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: isDark ? Colors.white38 : Colors.black38,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ── Rider row ──────────────────────────────────────────────────────────────

  Widget _buildRiderRow(ThemeData theme, bool isDark, OrderModel o) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withValues(alpha: 0.04)
            : Colors.black.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isDark
              ? Colors.white10
              : Colors.black.withValues(alpha: 0.06),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.primaryLight, width: 2),
            ),
            child: CircleAvatar(
              backgroundColor: AppColors.primaryLight.withValues(alpha: 0.15),
              child: Text(
                o.riderName!.substring(0, 1),
                style: theme.textTheme.titleMedium?.copyWith(
                  color: AppColors.primaryLight,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(o.riderName!,
                    style: theme.textTheme.titleSmall
                        ?.copyWith(fontWeight: FontWeight.bold)),
                Row(
                  children: [
                    const Icon(Icons.star_rounded,
                        size: 13, color: Color(0xFFF59E0B)),
                    const SizedBox(width: 3),
                    Text('${o.riderRating}  •  Delivery Rider',
                        style: theme.textTheme.bodySmall?.copyWith(
                            color: isDark ? Colors.white54 : Colors.black45)),
                  ],
                ),
              ],
            ),
          ),
          _RoundIconButton(
              icon: Icons.phone_rounded, color: AppColors.success, onTap: () {}),
          const SizedBox(width: 8),
          _RoundIconButton(
              icon: Icons.chat_rounded,
              color: AppColors.primaryLight,
              onTap: () {}),
        ],
      ),
    );
  }

  // ── Invoice ────────────────────────────────────────────────────────────────

  Widget _buildInvoice(ThemeData theme, bool isDark, OrderModel o) {
    final border = isDark
        ? Colors.white10
        : AppColors.primaryLight.withValues(alpha: 0.15);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withValues(alpha: 0.04)
            : AppColors.primaryLight.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: border),
      ),
      child: Column(
        children: [
          _invoiceRow(theme, isDark, 'Cylinder Price',
              'AED ${o.price.toStringAsFixed(0)}', false),
          const SizedBox(height: 8),
          _invoiceRow(theme, isDark, 'Delivery Fee',
              'AED ${o.deliveryFee.toStringAsFixed(0)}', false),
          const SizedBox(height: 10),
          Divider(
              height: 1,
              color: isDark
                  ? Colors.white12
                  : Colors.black.withValues(alpha: 0.06)),
          const SizedBox(height: 10),
          _invoiceRow(
              theme, isDark, 'Total Amount', 'AED ${o.total.toStringAsFixed(0)}', true),
        ],
      ),
    );
  }

  Widget _invoiceRow(ThemeData theme, bool isDark, String label, String value,
      bool isTotal) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: isTotal
              ? theme.textTheme.titleSmall
                  ?.copyWith(fontWeight: FontWeight.w700)
              : theme.textTheme.bodyMedium?.copyWith(
                  color: isDark ? Colors.white54 : Colors.black54),
        ),
        Text(
          value,
          style: isTotal
              ? theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w800, color: AppColors.primaryLight)
              : theme.textTheme.bodyMedium
                  ?.copyWith(fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}

// ── Timeline step data ────────────────────────────────────────────────────────

class _TimelineStep {
  final String label;
  final IconData icon;
  const _TimelineStep(this.label, this.icon);
}
