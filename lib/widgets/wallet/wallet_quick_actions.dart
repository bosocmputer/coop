import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class WalletQuickActions extends StatelessWidget {
  final VoidCallback onTransfer;
  final VoidCallback onPayBill;
  final VoidCallback onTopUp;
  final VoidCallback onScan;

  const WalletQuickActions({super.key, required this.onTransfer, required this.onPayBill, required this.onTopUp, required this.onScan});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _ActionButton(icon: Icons.swap_horiz, label: 'โอนเงิน', color: AppColors.mainBlue, onTap: onTransfer),
          _ActionButton(icon: Icons.receipt_long, label: 'จ่ายบิล', color: AppColors.serviceSavings, onTap: onPayBill),
          _ActionButton(icon: Icons.add_circle_outline, label: 'เติมเงิน', color: AppColors.warning, onTap: onTopUp),
          _ActionButton(icon: Icons.qr_code_scanner, label: 'สแกน', color: AppColors.serviceWelfare, onTap: onScan),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ActionButton({required this.icon, required this.label, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(fontSize: 12, color: AppColors.textPrimary, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
