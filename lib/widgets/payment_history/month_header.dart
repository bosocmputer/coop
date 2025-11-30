import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class MonthHeader extends StatelessWidget {
  final String monthYear;

  const MonthHeader({super.key, required this.monthYear});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: AppColors.mainBlue.withOpacity(0.1), shape: BoxShape.circle),
            child: const Icon(Icons.calendar_month, color: AppColors.mainBlue, size: 18),
          ),
          const SizedBox(width: 10),
          Text(
            monthYear,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
          ),
        ],
      ),
    );
  }
}
