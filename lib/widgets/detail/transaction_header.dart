import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../models/stock_transaction.dart';

class TransactionHeader extends StatelessWidget {
  final StockTransaction transaction;

  const TransactionHeader({super.key, required this.transaction});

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
        return Icons.add_circle;
      case 'ขาย':
        return Icons.remove_circle;
      case 'ปรับปรุง':
        return Icons.sync;
      default:
        return Icons.circle;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.3), width: 1),
      ),
      child: Column(
        children: [
          // Icon with background
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), shape: BoxShape.circle),
            child: Icon(_getTypeIcon(), color: Colors.white, size: 48),
          ),
          const SizedBox(height: 16),
          Text(
            transaction.statusText,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 6),
          Text(transaction.dateTimeText, style: TextStyle(color: Colors.white.withValues(alpha: 0.85), fontSize: 13)),
          const SizedBox(height: 20),
          // Amount display
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
            child: Column(
              children: [
                Text('จำนวนเงิน', style: TextStyle(color: Colors.grey[600], fontSize: 13)),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(_getTypeIcon(), color: _getTypeColor(), size: 32),
                    const SizedBox(width: 8),
                    Text(
                      transaction.mainAmountText,
                      style: TextStyle(color: _getTypeColor(), fontSize: 32, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
