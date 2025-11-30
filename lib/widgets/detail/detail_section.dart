import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class DetailSection extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<DetailRow> rows;

  const DetailSection({super.key, required this.title, required this.icon, required this.rows});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: AppColors.mainBlue.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)),
                child: Icon(icon, color: AppColors.mainBlue, size: 20),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...rows.map((row) => _buildDetailRow(row)),
        ],
      ),
    );
  }

  Widget _buildDetailRow(DetailRow row) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(row.label, style: TextStyle(fontSize: 14, color: Colors.grey[700])),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              row.value,
              textAlign: TextAlign.right,
              style: TextStyle(fontSize: 14, fontWeight: row.isBold ? FontWeight.w600 : FontWeight.normal, color: row.valueColor ?? AppColors.textPrimary),
            ),
          ),
        ],
      ),
    );
  }
}

class DetailRow {
  final String label;
  final String value;
  final bool isBold;
  final Color? valueColor;

  DetailRow({required this.label, required this.value, this.isBold = false, this.valueColor});
}
