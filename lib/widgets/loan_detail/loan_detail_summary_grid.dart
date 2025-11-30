import 'package:flutter/material.dart';
import '../../models/loan_contract_detail.dart';
import '../../theme/app_colors.dart';

class LoanDetailSummaryGrid extends StatelessWidget {
  final LoanContractDetail contract;

  const LoanDetailSummaryGrid({super.key, required this.contract});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _buildSummaryCard(icon: Icons.payments_outlined, iconColor: AppColors.success, label: 'เงินต้นจ่ายแล้ว', value: '฿${_formatAmount(contract.paidPrincipal)}'),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildSummaryCard(
                  icon: Icons.account_balance_outlined,
                  iconColor: AppColors.warning,
                  label: 'ดอกเบี้ยจ่ายแล้ว',
                  value: '฿${_formatAmount(contract.interestPaid)}',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildSummaryCard(icon: Icons.calendar_today, iconColor: AppColors.mainBlue, label: 'วันชำระถัดไป', value: contract.nextDueDate),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildSummaryCard(icon: Icons.percent, iconColor: AppColors.error, label: 'อัตราดอกเบี้ย', value: '${contract.annualInterestRate}%'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard({required IconData icon, required Color iconColor, required String label, required String value}) {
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
          Icon(icon, color: iconColor, size: 24),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
          ),
        ],
      ),
    );
  }

  String _formatAmount(double amount) {
    return amount.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},');
  }
}
