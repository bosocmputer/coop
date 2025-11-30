import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class LoanQuickActions extends StatelessWidget {
  final VoidCallback? onNewLoan;
  final VoidCallback? onLoanList;
  final VoidCallback? onHistory;

  const LoanQuickActions({super.key, this.onNewLoan, this.onLoanList, this.onHistory});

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
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildActionItem(icon: Icons.add_circle_outline, label: 'ขอกู้ใหม่', color: AppColors.success, onTap: onNewLoan),
          _buildActionItem(icon: Icons.list_alt, label: 'รายการกู้', color: AppColors.info, onTap: onLoanList),
          _buildActionItem(icon: Icons.history, label: 'ประวัติ', color: AppColors.warning, onTap: onHistory),
        ],
      ),
    );
  }

  Widget _buildActionItem({required IconData icon, required String label, required Color color, VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap ?? () {},
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
              child: Icon(icon, color: color, size: 30),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.textPrimary),
            ),
          ],
        ),
      ),
    );
  }
}
