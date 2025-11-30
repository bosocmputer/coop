import 'package:flutter/material.dart';
import '../../models/loan_report_item.dart';
import '../../theme/app_colors.dart';

class LoanReportSummaryCard extends StatelessWidget {
  final LoanSummary summary;

  const LoanReportSummaryCard({super.key, required this.summary});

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
            'สรุปรายการเงินกู้',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _buildStatColumn(value: summary.activeCount.toString(), label: 'กำลังชำระ', color: AppColors.mainBlue),
              ),
              Container(width: 1, height: 50, color: AppColors.border),
              Expanded(
                child: _buildStatColumn(value: summary.completedCount.toString(), label: 'ชำระครบ', color: AppColors.success),
              ),
              Container(width: 1, height: 50, color: AppColors.border),
              Expanded(
                child: _buildStatColumn(value: summary.pendingCount.toString(), label: 'รออนุมัติ', color: AppColors.warning),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatColumn({required String value, required String label, required Color color}) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: color),
        ),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 14, color: AppColors.textSecondary)),
      ],
    );
  }
}
