import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class InstallmentSelector extends StatelessWidget {
  final int selectedInstallments;
  final Function(int) onSelected;
  final List<int> options;

  const InstallmentSelector({super.key, required this.selectedInstallments, required this.onSelected, this.options = const [6, 12, 18, 24, 36]});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: options.map((installments) {
        final isSelected = selectedInstallments == installments;
        return GestureDetector(
          onTap: () => onSelected(installments),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.mainBlue : Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: isSelected ? AppColors.mainBlue : AppColors.border, width: 1),
            ),
            child: Text(
              '$installments งวด',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: isSelected ? Colors.white : AppColors.textSecondary),
            ),
          ),
        );
      }).toList(),
    );
  }
}
