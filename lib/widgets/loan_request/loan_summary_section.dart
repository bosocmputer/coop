import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class LoanSummarySection extends StatelessWidget {
  final String loanTypeName;
  final double amount;
  final int installments;
  final double interestRate;
  final double monthlyPayment;

  const LoanSummarySection({super.key, required this.loanTypeName, required this.amount, required this.installments, required this.interestRate, required this.monthlyPayment});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: AppColors.mainBlue.withOpacity(0.1), shape: BoxShape.circle),
                child: const Icon(Icons.description, color: AppColors.mainBlue, size: 20),
              ),
              const SizedBox(width: 10),
              const Text(
                'สรุปรายละเอียด',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 12),
          _buildSummaryRow('ประเภทเงินกู้', loanTypeName),
          const SizedBox(height: 8),
          _buildSummaryRow('จำนวนเงิน', '฿${_formatAmount(amount)}'),
          const SizedBox(height: 8),
          _buildSummaryRow('ระยะเวลา', '$installments งวด'),
          const SizedBox(height: 8),
          _buildSummaryRow('อัตราดอกเบี้ย', '${interestRate.toStringAsFixed(1)}% ต่อปี'),
          const SizedBox(height: 8),
          _buildSummaryRow('ยอดผ่อนต่อเดือน', '฿${_formatAmount(monthlyPayment)}', isHighlight: true),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isHighlight = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 14, color: AppColors.textSecondary)),
        Text(
          value,
          style: TextStyle(
            fontSize: isHighlight ? 16 : 14,
            fontWeight: isHighlight ? FontWeight.bold : FontWeight.w600,
            color: isHighlight ? AppColors.mainBlue : AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  String _formatAmount(double amount) {
    return amount.toStringAsFixed(2).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},');
  }
}
