import 'package:flutter/material.dart';
import '../../models/wallet_transaction.dart';
import '../../theme/app_colors.dart';

class TransactionListItem extends StatelessWidget {
  final WalletTransaction transaction;

  const TransactionListItem({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    final isIncome = transaction.type == TransactionType.income;
    final amountColor = isIncome ? AppColors.success : AppColors.error;
    final amountPrefix = isIncome ? '+' : '-';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          // Transaction icon
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(color: amountColor.withOpacity(0.1), shape: BoxShape.circle),
            child: Icon(isIncome ? Icons.arrow_downward : Icons.arrow_upward, color: amountColor, size: 22),
          ),
          const SizedBox(width: 12),
          // Description and date
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.description,
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: AppColors.textPrimary),
                ),
                const SizedBox(height: 4),
                Text(transaction.dateTime, style: const TextStyle(fontSize: 12, color: AppColors.textHint)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          // Amount
          Text(
            '$amountPrefix฿${_formatAmount(transaction.amount.abs())}',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: amountColor),
          ),
        ],
      ),
    );
  }

  String _formatAmount(double amount) {
    return amount.toStringAsFixed(2).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},');
  }
}
