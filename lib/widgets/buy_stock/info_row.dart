import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final String? unit;
  final bool isBold;
  final bool isDivider;

  const InfoRow({super.key, required this.label, required this.value, this.unit, this.isBold = false, this.isDivider = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: TextStyle(fontSize: isBold ? 16 : 14, color: isBold ? AppColors.textPrimary : Colors.grey[700], fontWeight: isBold ? FontWeight.w600 : FontWeight.normal),
            ),
            Row(
              children: [
                Text(
                  value,
                  style: TextStyle(fontSize: isBold ? 18 : 15, fontWeight: isBold ? FontWeight.bold : FontWeight.w600, color: AppColors.textPrimary),
                ),
                if (unit != null) ...[
                  const SizedBox(width: 4),
                  Text(
                    unit!,
                    style: TextStyle(fontSize: isBold ? 15 : 14, color: Colors.grey[600], fontWeight: FontWeight.normal),
                  ),
                ],
              ],
            ),
          ],
        ),
        if (isDivider) ...[const SizedBox(height: 12), Divider(color: Colors.grey[300], height: 1)],
      ],
    );
  }
}
