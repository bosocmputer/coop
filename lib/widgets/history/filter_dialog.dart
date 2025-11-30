import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class FilterDialog extends StatefulWidget {
  final String currentFilter;

  const FilterDialog({super.key, required this.currentFilter});

  @override
  State<FilterDialog> createState() => _FilterDialogState();
}

class _FilterDialogState extends State<FilterDialog> {
  late String selectedFilter;

  @override
  void initState() {
    super.initState();
    selectedFilter = widget.currentFilter;
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('กรองรายการ'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [_buildFilterOption('ทั้งหมด'), _buildFilterOption('ซื้อ'), _buildFilterOption('ขาย'), _buildFilterOption('ปรับปรุง')],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text('ยกเลิก', style: TextStyle(color: AppColors.textSecondary)),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, selectedFilter),
          child: Text('ตกลง', style: TextStyle(color: AppColors.mainBlue)),
        ),
      ],
    );
  }

  Widget _buildFilterOption(String filter) {
    final isSelected = selectedFilter == filter;
    return ListTile(
      title: Text(
        filter,
        style: TextStyle(color: isSelected ? AppColors.mainBlue : AppColors.textPrimary, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal),
      ),
      leading: Radio<String>(
        value: filter,
        groupValue: selectedFilter,
        onChanged: (value) {
          setState(() {
            selectedFilter = value!;
          });
        },
        activeColor: AppColors.mainBlue,
      ),
      onTap: () {
        setState(() {
          selectedFilter = filter;
        });
      },
    );
  }
}
