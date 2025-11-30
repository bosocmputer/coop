import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../models/coop_stock_transaction.dart';

class StockTransactionItem extends StatelessWidget {
  final CoopStockTransaction transaction;

  const StockTransactionItem({super.key, required this.transaction});

  Color _getTypeColor() {
    switch (transaction.type) {
      case 'ซื้อ':
        return AppColors.success;
      case 'ขาย':
        return AppColors.error;
      case 'ปรับปรุง':
        return AppColors.mainBlue;
      default:
        return Colors.grey;
    }
  }

  IconData _getTypeIcon() {
    switch (transaction.type) {
      case 'ซื้อ':
        return Icons.add_circle_outline;
      case 'ขาย':
        return Icons.remove_circle_outline;
      case 'ปรับปรุง':
        return Icons.sync;
      default:
        return Icons.circle_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          // Left section - Icon and details
          Expanded(
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: _getTypeColor().withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)),
                  child: Icon(_getTypeIcon(), color: _getTypeColor(), size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        transaction.monthYear,
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.grey[800]),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        transaction.transactionText,
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: _getTypeColor()),
                      ),
                      const SizedBox(height: 2),
                      Text(transaction.priceText, style: TextStyle(fontSize: 11, color: Colors.grey[500])),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Right section - Amount and date
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                transaction.amountText,
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: _getTypeColor()),
              ),
              const SizedBox(height: 4),
              Text(transaction.dateTimeText, style: TextStyle(fontSize: 9, color: Colors.grey[500])),
            ],
          ),
        ],
      ),
    );
  }
}
