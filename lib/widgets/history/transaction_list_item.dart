import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../models/stock_transaction.dart';
import '../../screens/stock_order_detail_page.dart';

class TransactionListItem extends StatelessWidget {
  final StockTransaction transaction;

  const TransactionListItem({super.key, required this.transaction});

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

  Color _getAmountColor() {
    return transaction.amount >= 0 ? AppColors.success : AppColors.error;
  }

  IconData _getAmountIcon() {
    return transaction.amount >= 0 ? Icons.arrow_upward : Icons.arrow_downward;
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
    return InkWell(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => StockOrderDetailPage(transaction: transaction)));
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2))],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Left section - Details with icon
            Expanded(
              flex: 3,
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
                          transaction.type,
                          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: _getTypeColor()),
                        ),
                        const SizedBox(height: 2),
                        Text(transaction.monthYear, style: TextStyle(fontSize: 12, color: Colors.grey[700])),
                        Text('ราคา ${transaction.pricePerShare.toStringAsFixed(0)} บาท', style: TextStyle(fontSize: 11, color: Colors.grey[500])),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            // Middle section - Quantity
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(8)),
              child: Text(
                '${transaction.quantity.toStringAsFixed(0)} หุ้น',
                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
              ),
            ),
            // Right section - Amount and DateTime
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: _getAmountColor().withValues(alpha: 0.1), borderRadius: BorderRadius.circular(6)),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(_getAmountIcon(), size: 12, color: _getAmountColor()),
                      const SizedBox(width: 4),
                      Text(
                        '${transaction.amount.abs().toStringAsFixed(2)}',
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: _getAmountColor()),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                Text(transaction.dateTimeText, style: TextStyle(fontSize: 9, color: Colors.grey[500])),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
