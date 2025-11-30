import 'package:flutter/material.dart';
import '../../models/loan_contract_detail.dart';
import '../../theme/app_colors.dart';

class LoanDetailHeaderCard extends StatelessWidget {
  final LoanContractDetail contract;

  const LoanDetailHeaderCard({super.key, required this.contract});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: AppColors.shadowGrey, blurRadius: 4, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Contract number
          Row(
            children: [
              const Text('เลขที่สัญญา:', style: TextStyle(fontSize: 14, color: AppColors.textSecondary)),
              const SizedBox(width: 8),
              Text(
                contract.contractNumber,
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Outstanding balance
          const Text('ยอดคงเหลือ', style: TextStyle(fontSize: 14, color: AppColors.textSecondary)),
          const SizedBox(height: 4),
          Text(
            '฿${_formatAmount(contract.outstandingBalance)}',
            style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: AppColors.mainBlue),
          ),
          const SizedBox(height: 16),
          // Progress bar
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: contract.paidPercent / 100,
              backgroundColor: AppColors.border,
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.success),
              minHeight: 10,
            ),
          ),
          const SizedBox(height: 12),
          // Progress info row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'ชำระแล้ว ${contract.paidPercent}%',
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.success),
              ),
              Text('งวดที่ ${contract.currentInstallment}/${contract.totalInstallments}', style: const TextStyle(fontSize: 14, color: AppColors.textSecondary)),
            ],
          ),
        ],
      ),
    );
  }

  String _formatAmount(double amount) {
    return amount.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},');
  }
}
