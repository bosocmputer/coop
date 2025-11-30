import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class LoanSummaryCard extends StatelessWidget {
  final double outstandingBalance;
  final double totalLoanAmount;

  const LoanSummaryCard({super.key, required this.outstandingBalance, required this.totalLoanAmount});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [AppColors.mainBlue, AppColors.mainBlueDark]),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8, offset: const Offset(0, 4))],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'ยอดเงินกู้คงเหลือ',
                  style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), shape: BoxShape.circle),
                  child: const Icon(Icons.account_balance_wallet, color: Colors.white, size: 28),
                ),
              ],
            ),
            const SizedBox(height: 24),
            _buildAmountRow(label: 'ยอดเงินกู้คงเหลือ', amount: outstandingBalance),
            const SizedBox(height: 16),
            _buildAmountRow(label: 'เงินกู้ทั้งหมด', amount: totalLoanAmount),
          ],
        ),
      ),
    );
  }

  Widget _buildAmountRow({required String label, required double amount}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 14)),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              _formatAmount(amount),
              style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(width: 4),
            const Padding(
              padding: EdgeInsets.only(bottom: 4),
              child: Text('บาท', style: TextStyle(color: Colors.white, fontSize: 14)),
            ),
          ],
        ),
      ],
    );
  }

  String _formatAmount(double amount) {
    return amount.toStringAsFixed(2).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},');
  }
}
