import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../models/stock_transaction.dart';
import '../widgets/history/search_filter_bar.dart';
import '../widgets/history/transaction_list_item.dart';
import '../widgets/history/filter_dialog.dart';

class HistoryTab extends StatefulWidget {
  const HistoryTab({super.key});

  @override
  State<HistoryTab> createState() => _HistoryTabState();
}

class _HistoryTabState extends State<HistoryTab> {
  List<StockTransaction> _allTransactions = [];
  List<StockTransaction> _filteredTransactions = [];
  String _currentFilter = 'ทั้งหมด';

  @override
  void initState() {
    super.initState();
    _allTransactions = StockTransaction.getMockData();
    _filteredTransactions = _allTransactions;
  }

  void _showFilterDialog() async {
    final result = await showDialog<String>(
      context: context,
      builder: (context) => FilterDialog(currentFilter: _currentFilter),
    );

    if (result != null && result != _currentFilter) {
      setState(() {
        _currentFilter = result;
        _applyFilter();
      });
    }
  }

  void _applyFilter() {
    if (_currentFilter == 'ทั้งหมด') {
      _filteredTransactions = _allTransactions;
    } else {
      _filteredTransactions = _allTransactions.where((transaction) => transaction.type == _currentFilter).toList();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Blue Header Section
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [AppColors.mainBlue, AppColors.mainBlueDark]),
          ),
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  // Title row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.history, color: Colors.white.withValues(alpha: 0.9), size: 24),
                      const SizedBox(width: 8),
                      const Text(
                        'ประวัติหุ้น',
                        style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Search and filter bar
                  SearchFilterBar(onFilterTap: _showFilterDialog),
                  const SizedBox(height: 8),
                  // Filter chip display
                  if (_currentFilter != 'ทั้งหมด')
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Chip(
                        label: Text(
                          'กรอง: $_currentFilter',
                          style: const TextStyle(color: AppColors.mainBlueDark, fontSize: 12, fontWeight: FontWeight.w500),
                        ),
                        backgroundColor: Colors.white,
                        deleteIcon: const Icon(Icons.close, size: 16, color: AppColors.mainBlueDark),
                        onDeleted: () {
                          setState(() {
                            _currentFilter = 'ทั้งหมด';
                            _applyFilter();
                          });
                        },
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
        // Transaction list section
        Expanded(
          child: Container(
            color: AppColors.background,
            child: _filteredTransactions.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.inbox_outlined, size: 64, color: Colors.grey[400]),
                        const SizedBox(height: 16),
                        Text('ไม่พบรายการ', style: TextStyle(fontSize: 16, color: Colors.grey[600])),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemCount: _filteredTransactions.length,
                    itemBuilder: (context, index) {
                      return TransactionListItem(transaction: _filteredTransactions[index]);
                    },
                  ),
          ),
        ),
      ],
    );
  }
}
