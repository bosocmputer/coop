import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class WalletCard extends StatelessWidget {
  final String accountNumber;
  final double balance;
  final bool isAccountVisible;
  final VoidCallback onToggleVisibility;
  final VoidCallback onCopyAccount;
  final VoidCallback onSettings;

  const WalletCard({
    super.key,
    required this.accountNumber,
    required this.balance,
    required this.isAccountVisible,
    required this.onToggleVisibility,
    required this.onCopyAccount,
    required this.onSettings,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(gradient: AppColors.blueGradient, borderRadius: BorderRadius.circular(16), boxShadow: AppColors.createCardShadow()),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Wallet icon and type
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(color: AppColors.textOnPrimary.withOpacity(0.2), borderRadius: BorderRadius.circular(8)),
                    child: const Icon(Icons.account_balance_wallet, color: AppColors.textOnPrimary, size: 24),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'วอลเล็ต',
                    style: TextStyle(color: AppColors.textOnPrimary, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              // Account number with toggle and copy
              Row(
                children: [
                  IconButton(
                    icon: Icon(isAccountVisible ? Icons.visibility : Icons.visibility_off, color: AppColors.textOnPrimary, size: 20),
                    onPressed: onToggleVisibility,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                  const SizedBox(width: 8),
                  Text(isAccountVisible ? accountNumber : '***-***-*****', style: const TextStyle(color: AppColors.textOnPrimary, fontSize: 14)),
                  const SizedBox(width: 4),
                  IconButton(
                    icon: const Icon(Icons.copy, color: AppColors.textOnPrimary, size: 18),
                    onPressed: onCopyAccount,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),
          // Balance section
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('ยอดเงินที่ใช้ได้', style: TextStyle(color: AppColors.textOnPrimary.withOpacity(0.8), fontSize: 14)),
                  const SizedBox(height: 4),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        _formatAmount(balance),
                        style: const TextStyle(color: AppColors.textOnPrimary, fontSize: 32, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(width: 8),
                      const Text('บาท', style: TextStyle(color: AppColors.textOnPrimary, fontSize: 16)),
                    ],
                  ),
                ],
              ),
              // Settings button
              IconButton(
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: AppColors.textOnPrimary.withOpacity(0.2), shape: BoxShape.circle),
                  child: const Icon(Icons.settings, color: AppColors.textOnPrimary, size: 20),
                ),
                onPressed: onSettings,
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatAmount(double amount) {
    return amount.toStringAsFixed(2).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},');
  }
}
