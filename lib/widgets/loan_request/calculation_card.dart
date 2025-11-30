import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class CalculationCard extends StatelessWidget {
  final double monthlyPayment;
  final double totalInterest;
  final double totalRepayment;

  const CalculationCard({super.key, required this.monthlyPayment, required this.totalInterest, required this.totalRepayment});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.mainBlue.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.mainBlue.withOpacity(0.3), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: AppColors.mainBlue.withOpacity(0.1), shape: BoxShape.circle),
                child: const Icon(Icons.calculate, color: AppColors.mainBlue, size: 20),
              ),
              const SizedBox(width: 10),
              const Text(
                'การคำนวณเบื้องต้น',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.mainBlue),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildRow('ยอดผ่อนต่อเดือน', monthlyPayment),
          const SizedBox(height: 12),
          _buildRow('ดอกเบี้ยรวม', totalInterest),
          const SizedBox(height: 12),
          _buildRow('ยอดชำระรวมทั้งสิ้น', totalRepayment, isTotal: true),
        ],
      ),
    );
  }

  Widget _buildRow(String label, double amount, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 14, color: isTotal ? AppColors.textPrimary : AppColors.textSecondary, fontWeight: isTotal ? FontWeight.bold : FontWeight.normal),
        ),
        Text(
          '฿${_formatAmount(amount)}',
          style: TextStyle(fontSize: isTotal ? 18 : 16, fontWeight: FontWeight.bold, color: isTotal ? AppColors.mainBlue : AppColors.textPrimary),
        ),
      ],
    );
  }

  String _formatAmount(double amount) {
    return amount.toStringAsFixed(2).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},');
  }
}
