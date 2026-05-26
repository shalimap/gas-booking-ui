import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';

class NotificationItem {
  final String id;
  final String type; // 'order', 'alert', 'offer'
  final String title;
  final String body;
  final String time;
  bool isUnread;
  final IconData icon;
  final Color iconColor;

  NotificationItem({
    required this.id,
    required this.type,
    required this.title,
    required this.body,
    required this.time,
    this.isUnread = true,
    required this.icon,
    required this.iconColor,
  });
}

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  final List<NotificationItem> _notifications = [
    NotificationItem(
      id: '1',
      type: 'order',
      title: 'Order Out for Delivery 🚚',
      body: 'Your 22kg LPG cylinder order #UAE-84920 is out for delivery. Rider Faisal Al-Rashidi is on the way!',
      time: '5 mins ago',
      isUnread: true,
      icon: Icons.local_shipping_rounded,
      iconColor: AppColors.primaryLight,
    ),
    NotificationItem(
      id: '2',
      type: 'offer',
      title: 'Exclusive Weekend Offer! 🎉',
      body: 'Get 15% off on safety valves and accessories today. Use code SAFETY15 at checkout.',
      time: '1 hour ago',
      isUnread: true,
      icon: Icons.local_offer_rounded,
      iconColor: AppColors.success,
    ),
    NotificationItem(
      id: '3',
      type: 'alert',
      title: 'Safety Guidelines Reminder ⚠️',
      body: 'Keep your LPG cylinders outdoors or in well-ventilated areas. Check our complete safety guide.',
      time: '5 hours ago',
      isUnread: false,
      icon: Icons.warning_amber_rounded,
      iconColor: AppColors.error,
    ),
    NotificationItem(
      id: '4',
      type: 'order',
      title: 'Order Delivered Successfully ✅',
      body: 'Your order #UAE-83910 of a 11kg LPG cylinder has been successfully delivered and installed.',
      time: 'Yesterday',
      isUnread: false,
      icon: Icons.check_circle_rounded,
      iconColor: AppColors.success,
    ),
    NotificationItem(
      id: '5',
      type: 'offer',
      title: 'Eidiya Promo! 🌟',
      body: 'Reorder now and earn double reward points on your next booking. Valid for 3 days.',
      time: '2 days ago',
      isUnread: false,
      icon: Icons.stars_rounded,
      iconColor: Colors.amber,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<NotificationItem> _getFilteredNotifications(String filter) {
    if (filter == 'all') {
      return _notifications;
    }
    return _notifications.where((n) => n.type == filter).toList();
  }

  void _markAllAsRead() {
    setState(() {
      for (var n in _notifications) {
        n.isUnread = false;
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('All notifications marked as read'),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
      ),
    );
  }

  void _deleteNotification(String id) {
    setState(() {
      _notifications.removeWhere((n) => n.id == id);
    });
  }

  void _showDetails(NotificationItem item) {
    setState(() {
      item.isUnread = false;
    });

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return Container(
          decoration: BoxDecoration(
            color: isDark ? AppColors.surfaceDark : Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
          ),
          padding: EdgeInsets.fromLTRB(20.w, 24.h, 20.w, 32.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white24 : Colors.black12,
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              Row(
                children: [
                  Container(
                    width: 48.w,
                    height: 48.w,
                    decoration: BoxDecoration(
                      color: item.iconColor.withOpacity(0.12),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(item.icon, color: item.iconColor, size: 24.sp),
                  ),
                  SizedBox(width: 14.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.title,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: isDark ? Colors.white : AppColors.navy,
                              ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          item.time,
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: isDark ? Colors.white54 : Colors.black45,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              Text(
                item.body,
                style: TextStyle(
                  fontSize: 14.sp,
                  height: 1.5,
                  color: isDark ? Colors.white70 : Colors.black87,
                ),
              ),
              SizedBox(height: 28.h),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryLight,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(vertical: 14.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    elevation: 0,
                  ),
                  child: const Text('Close', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: Text(
          "Notifications",
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w900,
            letterSpacing: -0.5,
            color: isDark ? Colors.white : AppColors.navy,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Navigator.canPop(context)
            ? IconButton(
                icon: Icon(Icons.arrow_back_ios_new_rounded, size: 18.sp, color: isDark ? Colors.white : AppColors.navy),
                onPressed: () => Navigator.pop(context),
              )
            : null,
        actions: [
          if (_notifications.any((n) => n.isUnread))
            IconButton(
              icon: Icon(Icons.mark_chat_read_rounded, size: 20.sp, color: AppColors.primaryLight),
              tooltip: "Mark all as read",
              onPressed: _markAllAsRead,
            ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // ── Tab Bar Filters ──────────────────────────────────────
            Container(
              margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: isDark ? AppColors.surfaceDark : Colors.white,
                borderRadius: BorderRadius.circular(12.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(isDark ? 0.2 : 0.04),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: TabBar(
                controller: _tabController,
                indicator: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.r),
                  color: isDark
                      ? AppColors.primaryLight.withOpacity(0.12)
                      : AppColors.primaryLight.withOpacity(0.08),
                ),
                labelColor: AppColors.primaryLight,
                unselectedLabelColor: isDark ? Colors.white54 : Colors.black45,
                labelStyle: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.bold),
                tabs: const [
                  Tab(text: 'All'),
                  Tab(text: 'Orders'),
                  Tab(text: 'Alerts'),
                  Tab(text: 'Offers'),
                ],
              ),
            ),

            // ── Tab Bar Views ────────────────────────────────────────
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildNotificationList('all', isDark),
                  _buildNotificationList('order', isDark),
                  _buildNotificationList('alert', isDark),
                  _buildNotificationList('offer', isDark),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationList(String filter, bool isDark) {
    final list = _getFilteredNotifications(filter);

    if (list.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                color: isDark ? Colors.white.withOpacity(0.02) : Colors.black.withOpacity(0.02),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.notifications_none_rounded,
                size: 64.sp,
                color: isDark ? Colors.white24 : Colors.black26,
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              "All Caught Up!",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16.sp,
                color: isDark ? Colors.white70 : AppColors.navy,
              ),
            ),
            SizedBox(height: 6.h),
            Text(
              "No notifications found here.",
              style: TextStyle(
                fontSize: 12.sp,
                color: isDark ? Colors.white30 : Colors.black38,
              ),
            ),
          ],
        ),
      ).animate().fade(duration: 300.ms);
    }

    return ListView.builder(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.only(
        left: 16.w,
        right: 16.w,
        top: 8.h,
        bottom: 110.h,
      ),
      itemCount: list.length,
      itemBuilder: (context, index) {
        final item = list[index];
        return Dismissible(
          key: Key(item.id),
          direction: DismissDirection.endToStart,
          onDismissed: (_) {
            _deleteNotification(item.id);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: const Text('Notification cleared'),
                action: SnackBarAction(
                  label: 'Undo',
                  textColor: AppColors.primaryLight,
                  onPressed: () {
                    setState(() {
                      _notifications.insert(index, item);
                    });
                  },
                ),
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
              ),
            );
          },
          background: Container(
            margin: EdgeInsets.only(bottom: 12.h),
            alignment: Alignment.centerRight,
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            decoration: BoxDecoration(
              color: AppColors.error.withOpacity(0.9),
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: const Icon(Icons.delete_outline_rounded, color: Colors.white),
          ),
          child: GestureDetector(
            onTap: () => _showDetails(item),
            child: Container(
              margin: EdgeInsets.only(bottom: 12.h),
              padding: EdgeInsets.all(14.w),
              decoration: BoxDecoration(
                color: isDark ? AppColors.surfaceDark : Colors.white,
                borderRadius: BorderRadius.circular(16.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(isDark ? 0.2 : 0.03),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
                border: item.isUnread
                    ? Border.all(color: AppColors.primaryLight.withOpacity(0.5), width: 1.5)
                    : null,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Icon
                  Container(
                    width: 42.w,
                    height: 42.w,
                    decoration: BoxDecoration(
                      color: item.iconColor.withOpacity(0.12),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(item.icon, color: item.iconColor, size: 20.sp),
                  ),
                  SizedBox(width: 12.w),

                  // Text content
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              item.type.toUpperCase(),
                              style: TextStyle(
                                fontSize: 9.sp,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 0.8,
                                color: item.iconColor,
                              ),
                            ),
                            Text(
                              item.time,
                              style: TextStyle(
                                fontSize: 10.sp,
                                color: isDark ? Colors.white38 : Colors.black38,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          item.title,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13.sp,
                            color: isDark ? Colors.white : AppColors.navy,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          item.body,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11.5.sp,
                            height: 1.4,
                            color: isDark ? Colors.white54 : Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Unread indicator dot
                  if (item.isUnread) ...[
                    SizedBox(width: 8.w),
                    Container(
                      width: 8.w,
                      height: 8.w,
                      decoration: const BoxDecoration(
                        color: AppColors.primaryLight,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.05, end: 0);
  }
}
