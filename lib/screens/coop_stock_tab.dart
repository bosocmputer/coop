import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../models/coop_stock_transaction.dart';
import '../widgets/coop_stock/stock_summary_card.dart';
import '../widgets/coop_stock/stock_info_section.dart';
import '../widgets/coop_stock/stock_transaction_item.dart';
import '../widgets/coop_stock/stock_filter_dialog.dart';
import '../widgets/coop_stock/stock_search_filter_bar.dart';

class CoopStockTab extends StatefulWidget {
  const CoopStockTab({super.key});

  @override
  State<CoopStockTab> createState() => _CoopStockTabState();
}

class _CoopStockTabState extends State<CoopStockTab> {
  List<CoopStockTransaction> _allTransactions = [];
  List<CoopStockTransaction> _filteredTransactions = [];
  DateTime? _filterStartDate;
  DateTime? _filterEndDate;
  String _filterOrderType = 'ทั้งหมด';

  @override
  void initState() {
    super.initState();
    _allTransactions = CoopStockTransaction.getMockData();
    _filteredTransactions = _allTransactions;
  }

  void _showFilterDialog() async {
    final result = await StockFilterDialog.show(context, startDate: _filterStartDate, endDate: _filterEndDate, orderType: _filterOrderType);
    if (result != null) {
      setState(() {
        _filterStartDate = result['startDate'];
        _filterEndDate = result['endDate'];
        _filterOrderType = result['orderType'];
        _applyFilters();
      });
    }
  }

  void _applyFilters() {
    setState(() {
      _filteredTransactions = _allTransactions.where((transaction) {
        // Filter by order type
        if (_filterOrderType != 'ทั้งหมด' && transaction.type != _filterOrderType) {
          return false;
        }
        // Filter by date range
        if (_filterStartDate != null && transaction.dateTime.isBefore(_filterStartDate!)) {
          return false;
        }
        if (_filterEndDate != null && transaction.dateTime.isAfter(_filterEndDate!.add(const Duration(days: 1)))) {
          return false;
        }
        return true;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Blue Header with AppBar
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [AppColors.mainBlue, AppColors.mainBlueDark]),
            ),
            child: SafeArea(
              bottom: false,
              child: Column(
                children: [
                  // AppBar Header
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 12.0),
                    child: Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back, color: Colors.white),
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                        const Expanded(
                          child: Text(
                            'หุ้นสหกรณ์',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                        ),
                        const SizedBox(width: 48),
                      ],
                    ),
                  ),
                  // Stock summary card
                  const StockSummaryCard(totalShares: 2500, totalValue: 125000),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
          // Scrollable body section
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // Stock info section
                  const Padding(padding: EdgeInsets.only(top: 8, bottom: 12), child: StockInfoSection(monthlyShares: 10, pricePerShare: 50, accumulatedValue: 2500)),
                  // Search and filter bar
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                    child: StockSearchFilterBar(onFilterTap: _showFilterDialog),
                  ),
                  // Transaction list section
                  _filteredTransactions.isEmpty
                      ? Padding(
                          padding: const EdgeInsets.symmetric(vertical: 40),
                          child: Column(
                            children: [
                              Icon(Icons.inbox_outlined, size: 64, color: Colors.grey[400]),
                              const SizedBox(height: 16),
                              Text('ไม่พบรายการ', style: TextStyle(fontSize: 16, color: Colors.grey[600])),
                            ],
                          ),
                        )
                      : ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          padding: const EdgeInsets.only(top: 8),
                          itemCount: _filteredTransactions.length,
                          itemBuilder: (context, index) {
                            return StockTransactionItem(transaction: _filteredTransactions[index]);
                          },
                        ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
