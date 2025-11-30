import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class LoanDetailItem extends StatelessWidget {
  final String loanType;
  final int currentInstallment;
  final int totalInstallments;
  final double paidPercent;
  final double remainingAmount;
  final double interestRate;

  const LoanDetailItem({
    super.key,
    required this.loanType,
    required this.currentInstallment,
    required this.totalInstallments,
    required this.paidPercent,
    required this.remainingAmount,
    required this.interestRate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      loanType,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                    ),
                    const SizedBox(height: 4),
                    Text('งวดที่ $currentInstallment / $totalInstallments', style: const TextStyle(fontSize: 14, color: AppColors.textSecondary)),
                    const SizedBox(height: 2),
                    Text(
                      'ชำระแล้ว ${paidPercent.toInt()} %',
                      style: const TextStyle(fontSize: 14, color: AppColors.success, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text('คงเหลือ', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                  Text(
                    '฿${_formatAmount(remainingAmount)}',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.error),
                  ),
                  const SizedBox(height: 4),
                  Text('อัตราดอกเบี้ย ${interestRate.toStringAsFixed(1)}%', style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: paidPercent / 100,
              backgroundColor: AppColors.border,
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.success),
              minHeight: 8,
            ),
          ),
        ],
      ),
    );
  }

  String _formatAmount(double amount) {
    return amount.toStringAsFixed(2).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},');
  }
}
