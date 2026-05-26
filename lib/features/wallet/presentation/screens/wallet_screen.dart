import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';

class TransactionItem {
  final String title;
  final String date;
  final double amount;
  final bool isCredit;
  final IconData icon;
  final Color iconColor;

  TransactionItem({
    required this.title,
    required this.date,
    required this.amount,
    required this.isCredit,
    required this.icon,
    required this.iconColor,
  });
}

class WalletScreen extends StatefulWidget {
  final bool isStandalone;
  const WalletScreen({super.key, this.isStandalone = false});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  final TextEditingController _amountController = TextEditingController(text: '100');
  String _selectedMethod = 'card'; // 'card', 'apple', 'bank'
  double _balance = 245.00;

  final List<TransactionItem> _transactions = [
    TransactionItem(
      title: 'Top Up Success 💳',
      date: 'Today, 02:30 PM',
      amount: 100.00,
      isCredit: true,
      icon: Icons.add_circle_outline_rounded,
      iconColor: AppColors.success,
    ),
    TransactionItem(
      title: 'Order #UAE-83910 Cylinder 🚚',
      date: 'Yesterday, 11:15 AM',
      amount: 115.00,
      isCredit: false,
      icon: Icons.local_shipping_rounded,
      iconColor: AppColors.primaryLight,
    ),
    TransactionItem(
      title: 'Promo Cashback Bonus 🌟',
      date: '15 May 2026, 06:00 PM',
      amount: 10.00,
      isCredit: true,
      icon: Icons.stars_rounded,
      iconColor: Colors.amber,
    ),
    TransactionItem(
      title: 'Wallet Auto-Refund 🔄',
      date: '12 May 2026, 09:30 AM',
      amount: 25.00,
      isCredit: true,
      icon: Icons.replay_rounded,
      iconColor: Colors.teal,
    ),
  ];

  void _quickAdd(int amount) {
    setState(() {
      _amountController.text = amount.toString();
    });
  }

  void _showSuccessDialog(double topUpAmount) {
    showGeneralDialog(
      context: context,
      barrierDismissible: false,
      barrierLabel: 'Success',
      transitionDuration: const Duration(milliseconds: 400),
      pageBuilder: (context, anim1, anim2) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return ScaleTransition(
          scale: CurvedAnimation(parent: anim1, curve: Curves.easeOutBack),
          child: AlertDialog(
            backgroundColor: isDark ? AppColors.surfaceDark : Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24.r)),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 72.w,
                  height: 72.w,
                  decoration: BoxDecoration(
                    color: AppColors.success.withOpacity(0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.check_circle_rounded, color: AppColors.success, size: 48.sp),
                ).animate().scale(delay: 200.ms, duration: 400.ms, curve: Curves.elasticOut),
                SizedBox(height: 20.h),
                Text(
                  'Top Up Successful!',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w900,
                        color: isDark ? Colors.white : AppColors.navy,
                      ),
                ),
                SizedBox(height: 10.h),
                Text(
                  'AED ${topUpAmount.toStringAsFixed(2)} has been successfully added to your wallet.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: isDark ? Colors.white70 : Colors.black54,
                  ),
                ),
                SizedBox(height: 24.h),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryLight,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      elevation: 0,
                    ),
                    child: const Text('Great!', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _processTopUp() {
    final double? amount = double.tryParse(_amountController.text);
    if (amount == null || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Please enter a valid top up amount'),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
        ),
      );
      return;
    }

    setState(() {
      _balance += amount;
      _transactions.insert(
        0,
        TransactionItem(
          title: 'Top Up Success 💳',
          date: 'Just now',
          amount: amount,
          isCredit: true,
          icon: Icons.add_circle_outline_rounded,
          iconColor: AppColors.success,
        ),
      );
    });

    _showSuccessDialog(amount);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: Text(
          "My Wallet",
          style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w900,
                color: isDark ? Colors.white : AppColors.navy,
              ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: widget.isStandalone || Navigator.canPop(context)
            ? IconButton(
                icon: Icon(Icons.arrow_back_ios_new_rounded, size: 18.sp, color: isDark ? Colors.white : AppColors.navy),
                onPressed: () => Navigator.pop(context),
              )
            : null,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.only(
            left: AppDimensions.paddingMd,
            right: AppDimensions.paddingMd,
            top: 8.h,
            bottom: widget.isStandalone ? 32.h : 110.h, // spacing to clear bottom nav
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── 1. Platinum Balance Card ─────────────────────────────
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(22.w),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24.r),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF0F1E36), Color(0xFF1B3B6F)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  border: Border.all(color: Colors.white.withOpacity(0.1), width: 1),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF0F1E36).withOpacity(0.25),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'AVAILABLE BALANCE',
                              style: TextStyle(
                                fontSize: 10.sp,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 1.2,
                                color: Colors.white.withOpacity(0.55),
                              ),
                            ),
                            SizedBox(height: 6.h),
                            Text(
                              'AED ${_balance.toStringAsFixed(2)}',
                              style: TextStyle(
                                fontSize: 28.sp,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                                letterSpacing: -0.5,
                              ),
                            ),
                          ],
                        ),
                        // Golden Luxury Chip
                        Container(
                          width: 38.w,
                          height: 28.h,
                          decoration: BoxDecoration(
                            gradient: AppColors.primaryGradient,
                            borderRadius: BorderRadius.circular(6.r),
                            border: Border.all(color: Colors.white.withOpacity(0.2), width: 1),
                          ),
                          child: Icon(Icons.wifi_rounded, color: AppColors.navy.withOpacity(0.6), size: 14.sp),
                        ),
                      ],
                    ),
                    SizedBox(height: 28.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'JIJIN',
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.5,
                            color: Colors.white70,
                          ),
                        ),
                        Text(
                          '•••• 8492',
                          style: TextStyle(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1.5,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.05, end: 0),

              SizedBox(height: 24.h),

              // ── 2. Top Up Section ────────────────────────────────────
              Text(
                "Quick Top Up Wallet",
                style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : AppColors.navy,
                    ),
              ),
              SizedBox(height: 12.h),

              Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.surfaceDark : Colors.white,
                  borderRadius: BorderRadius.circular(20.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(isDark ? 0.2 : 0.04),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Amount Input
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 2.h),
                      decoration: BoxDecoration(
                        color: isDark ? Colors.white.withOpacity(0.04) : const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(color: AppColors.primaryLight.withOpacity(0.3), width: 1),
                      ),
                      child: Row(
                        children: [
                          Text(
                            'AED',
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w900,
                              color: AppColors.primaryLight,
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Expanded(
                            child: TextField(
                              controller: _amountController,
                              keyboardType: TextInputType.number,
                              style: TextStyle(
                                fontSize: 18.sp,
                                fontWeight: FontWeight.bold,
                                color: isDark ? Colors.white : AppColors.navy,
                              ),
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                                hintText: 'Enter amount',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 14.h),

                    // Quick Values
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [50, 100, 200, 500].map((val) {
                        final isSelected = _amountController.text == val.toString();
                        return Expanded(
                          child: GestureDetector(
                            onTap: () => _quickAdd(val),
                            child: Container(
                              margin: EdgeInsets.symmetric(horizontal: 4.w),
                              padding: EdgeInsets.symmetric(vertical: 8.h),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppColors.primaryLight.withOpacity(0.12)
                                    : (isDark ? Colors.white.withOpacity(0.02) : const Color(0xFFF1F5F9)),
                                border: Border.all(
                                  color: isSelected ? AppColors.primaryLight : Colors.transparent,
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                              child: Center(
                                child: Text(
                                  '+$val',
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w900,
                                    color: isSelected ? AppColors.primaryLight : (isDark ? Colors.white70 : AppColors.navy),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),

                    SizedBox(height: 20.h),
                    const Divider(height: 1),
                    SizedBox(height: 20.h),

                    // Payment Method Options
                    Row(
                      children: [
                        _PaymentMethodTile(
                          id: 'card',
                          title: 'Card',
                          icon: Icons.credit_card_rounded,
                          selected: _selectedMethod == 'card',
                          isDark: isDark,
                          onSelect: (id) => setState(() => _selectedMethod = id),
                        ),
                        SizedBox(width: 8.w),
                        _PaymentMethodTile(
                          id: 'apple',
                          title: ' Pay',
                          icon: Icons.phone_android_rounded,
                          selected: _selectedMethod == 'apple',
                          isDark: isDark,
                          onSelect: (id) => setState(() => _selectedMethod = id),
                        ),
                        SizedBox(width: 8.w),
                        _PaymentMethodTile(
                          id: 'bank',
                          title: 'Transfer',
                          icon: Icons.account_balance_rounded,
                          selected: _selectedMethod == 'bank',
                          isDark: isDark,
                          onSelect: (id) => setState(() => _selectedMethod = id),
                        ),
                      ],
                    ),

                    SizedBox(height: 20.h),

                    // Top Up Button
                    SizedBox(
                      width: double.infinity,
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          borderRadius: BorderRadius.circular(12.r),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primaryLight.withOpacity(0.35),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: ElevatedButton(
                          onPressed: _processTopUp,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            padding: EdgeInsets.symmetric(vertical: 14.h),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                          ),
                          child: Text(
                            'PROCEED TO TOP UP',
                            style: TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 13.sp,
                              letterSpacing: 0.5,
                              color: AppColors.navy,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 150.ms, duration: 400.ms).slideY(begin: 0.05, end: 0),

              SizedBox(height: 24.h),

              // ── 3. Transaction History ────────────────────────────────
              Text(
                "Transaction History",
                style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : AppColors.navy,
                    ),
              ),
              SizedBox(height: 12.h),

              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _transactions.length,
                itemBuilder: (context, index) {
                  final tx = _transactions[index];
                  return Container(
                    margin: EdgeInsets.only(bottom: 10.h),
                    padding: EdgeInsets.all(12.w),
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.surfaceDark : Colors.white,
                      borderRadius: BorderRadius.circular(16.r),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(isDark ? 0.2 : 0.02),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 40.w,
                          height: 40.w,
                          decoration: BoxDecoration(
                            color: tx.iconColor.withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(tx.icon, color: tx.iconColor, size: 18.sp),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                tx.title,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13.sp,
                                  color: isDark ? Colors.white : AppColors.navy,
                                ),
                              ),
                              SizedBox(height: 2.h),
                              Text(
                                tx.date,
                                style: TextStyle(
                                  fontSize: 10.5.sp,
                                  color: isDark ? Colors.white38 : Colors.black38,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          '${tx.isCredit ? '+' : '-'} AED ${tx.amount.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 13.5.sp,
                            color: tx.isCredit ? AppColors.success : (isDark ? Colors.white70 : AppColors.navy),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ).animate().fadeIn(delay: 300.ms, duration: 400.ms).slideY(begin: 0.05, end: 0),
            ],
          ),
        ),
      ),
    );
  }
}

class _PaymentMethodTile extends StatelessWidget {
  final String id;
  final String title;
  final IconData icon;
  final bool selected;
  final bool isDark;
  final Function(String) onSelect;

  const _PaymentMethodTile({
    required this.id,
    required this.title,
    required this.icon,
    required this.selected,
    required this.isDark,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: () => onSelect(id),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.symmetric(vertical: 10.h),
          decoration: BoxDecoration(
            color: selected
                ? AppColors.primaryLight.withOpacity(0.08)
                : (isDark ? Colors.white.withOpacity(0.02) : const Color(0xFFF8FAFC)),
            border: Border.all(
              color: selected ? AppColors.primaryLight : (isDark ? Colors.white12 : Colors.black12),
              width: selected ? 1.5 : 1,
            ),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Column(
            children: [
              Icon(
                icon,
                color: selected ? AppColors.primaryLight : (isDark ? Colors.white54 : Colors.black45),
                size: 20.sp,
              ),
              SizedBox(height: 4.h),
              Text(
                title,
                style: TextStyle(
                  fontSize: 10.5.sp,
                  fontWeight: FontWeight.bold,
                  color: selected ? AppColors.primaryLight : (isDark ? Colors.white70 : AppColors.navy),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
