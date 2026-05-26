import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';

class WalletRewardsCard extends StatelessWidget {
  final VoidCallback? onWalletTap;
  final VoidCallback? onRewardsTap;

  const WalletRewardsCard({
    super.key,
    this.onWalletTap,
    this.onRewardsTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Row(
        children: [
          // Card 1: Wallet Balance
          Expanded(
            child: GestureDetector(
              onTap: onWalletTap,
              child: Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppDimensions.radiusLg), // 24.r
                  gradient: const LinearGradient(
                    colors: [Color(0xFF0D1F3C), Color(0xFF19325B)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF0D1F3C).withValues(alpha: 0.15),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Wallet Balance',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 11.sp,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.2,
                          ),
                        ),
                        Icon(
                          Icons.account_balance_wallet_rounded,
                          color: AppColors.primaryLight,
                          size: 18.sp,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'AED 245',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Tap to Top up',
                      style: TextStyle(
                        color: AppColors.primaryDark.withValues(alpha: 0.8),
                        fontSize: 9.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(width: 14.w),

          // Card 2: Reward Points
          Expanded(
            child: GestureDetector(
              onTap: onRewardsTap,
              child: Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppDimensions.radiusLg), // 24.r
                  gradient: const LinearGradient(
                    colors: [Color(0xFFC9A84C), Color(0xFFE4C978)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFC9A84C).withValues(alpha: 0.2),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Reward Points',
                          style: TextStyle(
                            color: Color(0xFF5A440D),
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.2,
                          ),
                        ),
                        Icon(
                          Icons.stars_rounded,
                          color: AppColors.navy,
                          size: 18.sp,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '1,250 pts',
                      style: TextStyle(
                        color: AppColors.navy,
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Redeem rewards',
                      style: TextStyle(
                        color: Color(0xFF7A601E),
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
