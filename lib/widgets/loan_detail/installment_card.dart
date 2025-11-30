import 'package:flutter/material.dart';
import '../../models/loan_contract_detail.dart';
import '../../theme/app_colors.dart';

class InstallmentCard extends StatelessWidget {
  final InstallmentItem installment;
  final bool showStatusBadge;

  const InstallmentCard({super.key, required this.installment, this.showStatusBadge = true});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: installment.isPaid ? AppColors.success.withOpacity(0.3) : AppColors.border, width: 1),
        boxShadow: [BoxShadow(color: AppColors.shadowGrey, blurRadius: 4, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Status badge
          if (showStatusBadge)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: installment.isPaid ? AppColors.success.withOpacity(0.1) : AppColors.warning.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(installment.isPaid ? Icons.check_circle : Icons.schedule, size: 14, color: installment.isPaid ? AppColors.success : AppColors.warning),
                  const SizedBox(width: 4),
                  Text(
                    installment.isPaid ? 'ชำระแล้ว' : 'รอชำระ',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: installment.isPaid ? AppColors.success : AppColors.warning),
                  ),
                ],
              ),
            ),
          // Top row: due date and amount
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(installment.isPaid ? 'วันที่ชำระ:' : 'กำหนดชำระ:', style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                  const SizedBox(height: 2),
                  Text(
                    installment.dueDate,
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(installment.isPaid ? 'ชำระแล้ว:' : 'รอชำระ:', style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                  Text(
                    '฿${_formatAmount(installment.totalAmount)}',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: installment.isPaid ? AppColors.success : AppColors.warning),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(),
          const SizedBox(height: 12),
          // Bottom row: principal and interest
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('เงินต้น', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                  Text(
                    '฿${_formatAmount(installment.principal)}',
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text('ดอกเบี้ย', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                  Text(
                    '฿${_formatAmount(installment.interest)}',
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                  ),
                ],
              ),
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
