import 'package:flutter/material.dart';
import '../../models/loan_contract_detail.dart';
import '../../theme/app_colors.dart';

class ContractDetailsCard extends StatelessWidget {
  final LoanContractDetail contract;

  const ContractDetailsCard({super.key, required this.contract});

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
          const Text(
            'รายละเอียดสัญญา',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
          ),
          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 12),
          _buildDetailRow('จำนวนเงินกู้', '฿${_formatAmount(contract.loanAmount)}'),
          const SizedBox(height: 8),
          _buildDetailRow('จำนวนงวด', '${contract.totalInstallments} งวด'),
          const SizedBox(height: 8),
          _buildDetailRow('อัตราดอกเบี้ย', '${contract.annualInterestRate}% ต่อปี'),
          const SizedBox(height: 8),
          _buildDetailRow('วันที่ทำสัญญา', contract.contractDate),
          const SizedBox(height: 8),
          _buildStatusRow(),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 14, color: AppColors.textSecondary)),
        Text(
          value,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
        ),
      ],
    );
  }

  Widget _buildStatusRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text('สถานะ', style: TextStyle(fontSize: 14, color: AppColors.textSecondary)),
        Row(
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: const BoxDecoration(color: AppColors.success, shape: BoxShape.circle),
            ),
            const SizedBox(width: 6),
            Text(
              contract.status,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.success),
            ),
          ],
        ),
      ],
    );
  }

  String _formatAmount(double amount) {
    return amount.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},');
  }
}
