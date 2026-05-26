import 'package:flutter/material.dart';

// ─────────────────────────────────────────
// Models
// ─────────────────────────────────────────

class QuickAction {
  final String title;
  final String subtitle;
  final IconData icon;
  final List<Color> gradientColors;
  final String routeName;

  const QuickAction({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.gradientColors,
    required this.routeName,
  });
}

class ActiveOrder {
  final String id;
  final String status;
  final String eta;
  final String riderName;
  final String riderRating;
  final String riderPhone;
  final double progress;
  final int stepIndex; // 0=Confirmed 1=Assigned 2=On Way 3=Delivered

  const ActiveOrder({
    required this.id,
    required this.status,
    required this.eta,
    required this.riderName,
    required this.riderRating,
    required this.riderPhone,
    required this.progress,
    required this.stepIndex,
  });
}

class CylinderProduct {
  final String id;
  final String name;
  final String category;
  final String weight;
  final double rating;
  final String eta;
  final double price;
  final String description;

  const CylinderProduct({
    required this.id,
    required this.name,
    required this.category,
    required this.weight,
    required this.rating,
    required this.eta,
    required this.price,
    required this.description,
  });
}

class RecentOrder {
  final String id;
  final String cylinderType;
  final String date;
  final double price;
  final String status;
  final Color statusColor;

  const RecentOrder({
    required this.id,
    required this.cylinderType,
    required this.date,
    required this.price,
    required this.status,
    required this.statusColor,
  });
}

class PromoOffer {
  final String id;
  final String badge;
  final String title;
  final String subtitle;
  final List<Color> gradientColors;
  final IconData icon;

  const PromoOffer({
    required this.id,
    required this.badge,
    required this.title,
    required this.subtitle,
    required this.gradientColors,
    required this.icon,
  });
}

class ServiceItem {
  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;
  final Color iconBgColor;

  const ServiceItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconColor,
    required this.iconBgColor,
  });
}

class SafetyTip {
  final String id;
  final String title;
  final String body;
  final IconData icon;
  final Color color;

  const SafetyTip({
    required this.id,
    required this.title,
    required this.body,
    required this.icon,
    required this.color,
  });
}

class BannerItem {
  final String title;
  final String subtitle;
  final String ctaText;
  final List<Color> gradientColors;

  const BannerItem({
    required this.title,
    required this.subtitle,
    required this.ctaText,
    required this.gradientColors,
  });
}

// ─────────────────────────────────────────
// Mock Data
// ─────────────────────────────────────────

class HomeMockData {
  HomeMockData._();

  // ── Banners (legacy BannerCarousel) ───

  static const List<BannerItem> banners = [
    BannerItem(
      title: 'Same-Day Gas Delivery',
      subtitle: 'Order before 6 PM — delivered today',
      ctaText: 'Book Now',
      gradientColors: [Color(0xFFC9A84C), Color(0xFFE4C978)],
    ),
    BannerItem(
      title: '20% Off First Order',
      subtitle: 'Use code WELCOME20 at checkout',
      ctaText: 'Claim Offer',
      gradientColors: [Color(0xFF0D1F3C), Color(0xFF1E3A5F)],
    ),
    BannerItem(
      title: 'Monthly Subscription',
      subtitle: 'Auto-refill — save AED 120/month',
      ctaText: 'Learn More',
      gradientColors: [Color(0xFF2A9D8F), Color(0xFF3AB5A6)],
    ),
  ];

  // ── Quick Actions ──────────────────────

  static const List<QuickAction> quickActions = [
    QuickAction(
      title: 'Emergency Gas',
      subtitle: 'Priority delivery',
      icon: Icons.bolt_rounded,
      gradientColors: [Color(0xFFE63946), Color(0xFFF4845F)],
      routeName: '/emergency',
    ),
    QuickAction(
      title: 'Refill Booking',
      subtitle: 'Book a cylinder',
      icon: Icons.propane_outlined,
      gradientColors: [Color(0xFFC9A84C), Color(0xFFE4C978)],
      routeName: '/booking',
    ),
    QuickAction(
      title: 'Subscription',
      subtitle: 'Auto-refill plans',
      icon: Icons.calendar_month_rounded,
      gradientColors: [Color(0xFF0D1F3C), Color(0xFF1A3560)],
      routeName: '/subscription',
    ),
    QuickAction(
      title: 'My Orders',
      subtitle: 'Track & reorder',
      icon: Icons.receipt_long_rounded,
      gradientColors: [Color(0xFF2A9D8F), Color(0xFF3AB5A6)],
      routeName: '/orders',
    ),
  ];

  // ── Active Order ───────────────────────

  static const ActiveOrder activeOrder = ActiveOrder(
    id: 'UAE-48291',
    status: 'Out for Delivery',
    eta: '12 mins',
    riderName: 'Ahmed Al-Mansoori',
    riderRating: '4.8',
    riderPhone: '+971 50 123 4567',
    progress: 0.72,
    stepIndex: 2,
  );

  // ── Promotions ─────────────────────────

  static const List<PromoOffer> promos = [
    PromoOffer(
      id: 'pr1',
      badge: 'NEW',
      title: '20% Off',
      subtitle: 'First order discount',
      gradientColors: [Color(0xFFC9A84C), Color(0xFFE4C978)],
      icon: Icons.local_offer_rounded,
    ),
    PromoOffer(
      id: 'pr2',
      badge: 'SAVE',
      title: 'Monthly Plan',
      subtitle: 'Save up to AED 120',
      gradientColors: [Color(0xFF0D1F3C), Color(0xFF1E3A5F)],
      icon: Icons.calendar_month_rounded,
    ),
    PromoOffer(
      id: 'pr3',
      badge: 'FREE',
      title: 'Free Delivery',
      subtitle: 'All Dubai orders today',
      gradientColors: [Color(0xFF2A9D8F), Color(0xFF3AB5A6)],
      icon: Icons.local_shipping_rounded,
    ),
    PromoOffer(
      id: 'pr4',
      badge: 'HOT',
      title: 'Refer & Earn',
      subtitle: 'AED 25 per referral',
      gradientColors: [Color(0xFF7209B7), Color(0xFFF72585)],
      icon: Icons.people_rounded,
    ),
  ];

  // ── Services ───────────────────────────

  static const List<ServiceItem> services = [
    ServiceItem(
      id: 'sv1',
      title: 'Residential',
      subtitle: 'Home gas supply',
      icon: Icons.home_rounded,
      iconColor: Color(0xFFC9A84C),
      iconBgColor: Color(0xFFFFF8E7),
    ),
    ServiceItem(
      id: 'sv2',
      title: 'Commercial',
      subtitle: 'Business & offices',
      icon: Icons.business_rounded,
      iconColor: Color(0xFF0D1F3C),
      iconBgColor: Color(0xFFE8EBF5),
    ),
    ServiceItem(
      id: 'sv3',
      title: 'Bulk Orders',
      subtitle: 'Large quantities',
      icon: Icons.inventory_2_rounded,
      iconColor: Color(0xFF2A9D8F),
      iconBgColor: Color(0xFFE0F5F3),
    ),
    ServiceItem(
      id: 'sv4',
      title: 'Maintenance',
      subtitle: 'Support & repairs',
      icon: Icons.build_rounded,
      iconColor: Color(0xFFE63946),
      iconBgColor: Color(0xFFFFEBED),
    ),
  ];

  // ── Cylinder Products ──────────────────

  static const List<CylinderProduct> products = [
    CylinderProduct(
      id: 'p1',
      name: 'Standard Domestic',
      category: 'Domestic',
      weight: '11 kg',
      rating: 4.9,
      eta: '30 mins',
      price: 75.0,
      description: 'Perfect for family kitchens. Lightweight steel construction.',
    ),
    CylinderProduct(
      id: 'p2',
      name: 'Premium Composite',
      category: 'Premium',
      weight: '22 kg',
      rating: 4.8,
      eta: '25 mins',
      price: 130.0,
      description:
          'Fiberglass composite. Explosion-proof with clear gas level view.',
    ),
    CylinderProduct(
      id: 'p3',
      name: 'Commercial Heavy',
      category: 'Commercial',
      weight: '44 kg',
      rating: 4.7,
      eta: '45 mins',
      price: 240.0,
      description: 'High-capacity cylinder for hotels and restaurants.',
    ),
    CylinderProduct(
      id: 'p4',
      name: 'Mini Portable',
      category: 'Mini Cylinder',
      weight: '5 kg',
      rating: 4.9,
      eta: '15 mins',
      price: 45.0,
      description: 'Compact cylinder for camping, BBQ, or minor home use.',
    ),
  ];

  // ── Recent Orders ──────────────────────

  static const List<RecentOrder> recentOrders = [
    RecentOrder(
      id: 'UAE-39102',
      cylinderType: 'Domestic 11 kg',
      date: '14 May 2026',
      price: 75.0,
      status: 'Delivered',
      statusColor: Color(0xFF2A9D8F),
    ),
    RecentOrder(
      id: 'UAE-37291',
      cylinderType: 'Premium 22 kg',
      date: '28 Apr 2026',
      price: 130.0,
      status: 'Delivered',
      statusColor: Color(0xFF2A9D8F),
    ),
    RecentOrder(
      id: 'UAE-35501',
      cylinderType: 'Mini 5 kg',
      date: '10 Apr 2026',
      price: 45.0,
      status: 'Delivered',
      statusColor: Color(0xFF2A9D8F),
    ),
  ];

  // ── Safety Tips ────────────────────────

  static const List<SafetyTip> safetyTips = [
    SafetyTip(
      id: 'st1',
      title: 'Leak Detection',
      body: 'Apply soapy water to all connections to check for leaks',
      icon: Icons.water_drop_rounded,
      color: Color(0xFF2A9D8F),
    ),
    SafetyTip(
      id: 'st2',
      title: 'Cylinder Safety',
      body: 'Store cylinders upright in cool, ventilated areas away from heat',
      icon: Icons.safety_check_rounded,
      color: Color(0xFFC9A84C),
    ),
    SafetyTip(
      id: 'st3',
      title: 'Emergency Help',
      body: 'Call UAE Civil Defense 997 immediately for gas emergencies',
      icon: Icons.emergency_rounded,
      color: Color(0xFFE63946),
    ),
    SafetyTip(
      id: 'st4',
      title: 'Regular Checkup',
      body: 'Schedule annual regulator and hose inspections',
      icon: Icons.health_and_safety_rounded,
      color: Color(0xFF4361EE),
    ),
  ];
}
