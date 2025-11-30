import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class StockInfoSection extends StatelessWidget {
  final int monthlyShares;
  final double pricePerShare;
  final double accumulatedValue;

  const StockInfoSection({super.key, required this.monthlyShares, required this.pricePerShare, required this.accumulatedValue});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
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
                child: const Icon(Icons.show_chart, color: AppColors.mainBlue, size: 24),
              ),
              const SizedBox(width: 12),
              const Text(
                'ข้อมูลหุ้นสหกรณ์',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _buildInfoRow('หุ้นสะสมรายเดือน', '$monthlyShares หุ้น'),
          const SizedBox(height: 16),
          _buildInfoRow('ทุนเรือนหุ้นทั้งหมด', '฿ ${pricePerShare.toStringAsFixed(0)} ต่อหุ้น'),
          const SizedBox(height: 16),
          _buildInfoRow('ทุนเรือนหุ้นสะสม', '฿ ${accumulatedValue.toStringAsFixed(0)}'),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontSize: 14, color: Colors.grey[700])),
        Text(
          value,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
        ),
      ],
    );
  }
}
