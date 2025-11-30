import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import 'loan_detail_item.dart';

class LoanData {
  final String loanType;
  final int currentInstallment;
  final int totalInstallments;
  final double paidPercent;
  final double remainingAmount;
  final double interestRate;

  const LoanData({
    required this.loanType,
    required this.currentInstallment,
    required this.totalInstallments,
    required this.paidPercent,
    required this.remainingAmount,
    required this.interestRate,
  });
}

class CurrentLoanDetailsSection extends StatelessWidget {
  final String nextDueDate;
  final double nextDueAmount;
  final List<LoanData> activeLoans;

  const CurrentLoanDetailsSection({super.key, required this.nextDueDate, required this.nextDueAmount, required this.activeLoans});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('กำหนดชำระ:', style: TextStyle(fontSize: 14, color: AppColors.textSecondary)),
                  const SizedBox(height: 4),
                  Text(
                    nextDueDate,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text('จำนวนเงิน', style: TextStyle(fontSize: 14, color: AppColors.textSecondary)),
                  Text(
                    '฿${_formatAmount(nextDueAmount)}',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.error),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Divider(),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'รายการเงินกู้ปัจจุบัน',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(color: AppColors.mainBlue.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                child: Text(
                  '${activeLoans.length} รายการ',
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.mainBlue),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...activeLoans.map(
            (loan) => LoanDetailItem(
              loanType: loan.loanType,
              currentInstallment: loan.currentInstallment,
              totalInstallments: loan.totalInstallments,
              paidPercent: loan.paidPercent,
              remainingAmount: loan.remainingAmount,
              interestRate: loan.interestRate,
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
