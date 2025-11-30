import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../models/loan_type.dart';

class LoanTypeCard extends StatelessWidget {
  final LoanType loanType;
  final bool isSelected;
  final VoidCallback onTap;

  const LoanTypeCard({super.key, required this.loanType, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isSelected ? AppColors.mainBlue : AppColors.border, width: isSelected ? 2 : 1),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4, offset: const Offset(0, 2))],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Selection indicator
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: isSelected ? AppColors.mainBlue : AppColors.borderDark, width: 2),
                  color: isSelected ? AppColors.mainBlue : Colors.transparent,
                ),
                child: isSelected ? const Icon(Icons.check, color: Colors.white, size: 16) : null,
              ),
              const SizedBox(width: 16),
              // Loan info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      loanType.name,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                    ),
                    const SizedBox(height: 4),
                    Text(loanType.description, style: const TextStyle(fontSize: 14, color: AppColors.textSecondary)),
                    const SizedBox(height: 4),
                    Text(
                      'วงเงินสูงสุด ฿${_formatAmount(loanType.maxAmount)}',
                      style: const TextStyle(fontSize: 13, color: AppColors.success, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
              // Interest rate badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(color: AppColors.mainBlue.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
                child: Text(
                  '${loanType.interestRate} %',
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.mainBlue),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatAmount(double amount) {
    return amount.toStringAsFixed(2).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},');
  }
}
