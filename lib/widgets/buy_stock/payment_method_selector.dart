import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class PaymentMethodSelector extends StatelessWidget {
  final String selectedMethod;
  final String selectedMethodLabel;
  final double walletBalance;
  final VoidCallback onTap;

  const PaymentMethodSelector({super.key, required this.selectedMethod, required this.selectedMethodLabel, required this.walletBalance, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey[300]!, width: 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: AppColors.mainBlue.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
                  child: const Icon(Icons.account_balance_wallet, color: AppColors.mainBlue, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    selectedMethodLabel,
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                  ),
                ),
                Icon(Icons.chevron_right, color: Colors.grey[600], size: 24),
              ],
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.only(left: 44),
              child: Text('ยอดคงเหลือ ${walletBalance.toStringAsFixed(2)} บาท', style: TextStyle(fontSize: 13, color: Colors.grey[600])),
            ),
          ],
        ),
      ),
    );
  }
}
