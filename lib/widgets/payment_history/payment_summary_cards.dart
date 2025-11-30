import 'package:flutter/material.dart';
import '../../models/payment_history_item.dart';
import '../../theme/app_colors.dart';

class PaymentSummaryCards extends StatelessWidget {
  final PaymentSummary summary;

  const PaymentSummaryCards({super.key, required this.summary});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          // Paid card
          Expanded(
            child: _SummaryCard(icon: Icons.check_circle, iconColor: AppColors.success, title: 'ชำระแล้ว', amount: summary.totalPaid, count: summary.countPaid),
          ),
          const SizedBox(width: 12),
          // Pending card
          Expanded(
            child: _SummaryCard(icon: Icons.access_time, iconColor: AppColors.warning, title: 'รอชำระ', amount: summary.totalPending, count: summary.countPending),
          ),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final double amount;
  final int count;

  const _SummaryCard({required this.icon, required this.iconColor, required this.title, required this.amount, required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: AppColors.shadowGrey, blurRadius: 4, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: iconColor.withOpacity(0.1), shape: BoxShape.circle),
                child: Icon(icon, color: iconColor, size: 20),
              ),
              const SizedBox(width: 8),
              Text(title, style: const TextStyle(fontSize: 14, color: AppColors.textSecondary)),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            '฿${_formatAmount(amount)}',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
          ),
          const SizedBox(height: 4),
          Text('$count รายการ', style: const TextStyle(fontSize: 12, color: AppColors.textHint)),
        ],
      ),
    );
  }

  String _formatAmount(double amount) {
    return amount.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},');
  }
}
