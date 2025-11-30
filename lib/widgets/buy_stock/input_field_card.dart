import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import 'package:flutter/services.dart';

class InputFieldCard extends StatelessWidget {
  final String label;
  final String value;
  final String? helperText;
  final bool isError;
  final IconData? icon;
  final Color? iconColor;
  final ValueChanged<String>? onChanged;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;

  const InputFieldCard({
    super.key,
    required this.label,
    required this.value,
    this.helperText,
    this.isError = false,
    this.icon,
    this.iconColor,
    this.onChanged,
    this.keyboardType,
    this.inputFormatters,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isError ? Colors.red[300]! : Colors.grey[300]!, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: TextStyle(fontSize: 13, color: Colors.grey[600], fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      initialValue: value,
                      onChanged: onChanged,
                      keyboardType: keyboardType ?? TextInputType.number,
                      inputFormatters: inputFormatters,
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                      decoration: const InputDecoration(border: InputBorder.none, isDense: true, contentPadding: EdgeInsets.zero),
                    ),
                  ],
                ),
              ),
              if (icon != null) ...[
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: (iconColor ?? AppColors.mainBlue).withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
                  child: Icon(icon, color: iconColor ?? AppColors.mainBlue, size: 20),
                ),
              ],
            ],
          ),
          if (helperText != null) ...[const SizedBox(height: 8), Text(helperText!, style: TextStyle(fontSize: 12, color: isError ? Colors.red[600] : Colors.grey[600]))],
        ],
      ),
    );
  }
}
