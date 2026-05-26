import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';

class PaymentsSection extends StatelessWidget {
  final VoidCallback? onAddPayment;

  const PaymentsSection({super.key, this.onAddPayment});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final cards = [
      _PaymentCardData(
        brand: 'Visa',
        lastFour: '4582',
        expiry: '12/28',
        isDefault: true,
        gradient: const LinearGradient(
          colors: [Color(0xFF1B2E5C), Color(0xFF0F1B3E)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        logoColor: Colors.white,
      ),
      _PaymentCardData(
        brand: 'Mastercard',
        lastFour: '7821',
        expiry: '09/27',
        isDefault: false,
        gradient: const LinearGradient(
          colors: [Color(0xFF2C3E50), Color(0xFF1A252F)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        logoColor: const Color(0xFFEB001B),
      ),
      _PaymentCardData(
        brand: 'Apple Pay',
        lastFour: '',
        expiry: 'Express',
        isDefault: false,
        gradient: const LinearGradient(
          colors: [Color(0xFF2D3142), Color(0xFF16171F)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        logoColor: Colors.white,
      ),
    ];

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Title
          Text(
            'Payment Methods',
            style: theme.textTheme.titleMedium?.copyWith(
              color: isDark ? AppColors.textPrimaryDark : AppColors.navy,
              fontWeight: FontWeight.w900,
              fontSize: 15.sp,
            ),
          ),
          const SizedBox(height: 12),

          // Horizontal Credit Cards Scroll (Height 100.h wrapped to avoid scroll blocking)
          SizedBox(
            height: 110.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemCount: cards.length,
              separatorBuilder: (context, index) => SizedBox(width: 12.w),
              itemBuilder: (context, index) {
                final card = cards[index];
                final isApple = card.brand == 'Apple Pay';

                return Container(
                  width: 195.w,
                  padding: EdgeInsets.all(12.w),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16.r),
                    gradient: card.gradient,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.15),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Card Top: Brand & Default indicator
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                isApple ? Icons.apple : Icons.credit_card_rounded,
                                color: Colors.white,
                                size: 16.sp,
                              ),
                              SizedBox(width: 4.w),
                              Text(
                                card.brand,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 11.sp,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ],
                          ),
                          if (card.isDefault)
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 1),
                              decoration: BoxDecoration(
                                color: AppColors.primaryLight,
                                borderRadius: BorderRadius.circular(4.r),
                              ),
                              child: Text(
                                'Default',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 7.sp,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ),
                        ],
                      ),

                      // Card Middle: Card number dots
                      Text(
                        isApple ? 'Device Wallet Connected' : '••••  ••••  ••••  ${card.lastFour}',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.85),
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.8,
                        ),
                      ),

                      // Card Bottom: Expiry Date
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            isApple ? 'Security Active' : 'EXP: ${card.expiry}',
                            style: TextStyle(
                              color: Colors.white54,
                              fontSize: 9.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Icon(
                            Icons.contactless_outlined,
                            color: Colors.white30,
                            size: 14.sp,
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 14),

          // Add Payment Method Button
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: onAddPayment,
              icon: Icon(Icons.add_card_rounded, size: 16.sp),
              label: const Text('Add Payment Method'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primaryLight,
                side: const BorderSide(color: AppColors.primaryLight, width: 1.5),
                padding: EdgeInsets.symmetric(vertical: 12.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14.r),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PaymentCardData {
  final String brand;
  final String lastFour;
  final String expiry;
  final bool isDefault;
  final LinearGradient gradient;
  final Color logoColor;

  const _PaymentCardData({
    required this.brand,
    required this.lastFour,
    required this.expiry,
    required this.isDefault,
    required this.gradient,
    required this.logoColor,
  });
}
