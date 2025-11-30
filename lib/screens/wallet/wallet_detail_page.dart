import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../models/wallet_transaction.dart';
import '../../widgets/wallet/wallet_card.dart';
import '../../widgets/wallet/wallet_quick_actions.dart';
import '../../widgets/wallet/transaction_list_item.dart';
import '../../theme/app_colors.dart';
import 'wallet_top_up_page.dart';
import 'account_settings_page.dart';

class WalletDetailPage extends StatefulWidget {
  const WalletDetailPage({super.key});

  @override
  State<WalletDetailPage> createState() => _WalletDetailPageState();
}

class _WalletDetailPageState extends State<WalletDetailPage> {
  // State
  bool _isAccountVisible = true;
  int _selectedViewTab = 0; // 0 = รายการเดินบัญชี, 1 = สรุปยอด
  int _selectedMonthTab = 0; // 0 = เดือนนี้, 1 = พฤศจิกายน, 2 = ตุลาคม

  // Mock data
  final String _accountNumber = '123-456-11111';
  final double _balance = 5000.00;
  final List<String> _months = ['เดือนนี้', 'พฤศจิกายน', 'ตุลาคม'];

  List<WalletTransaction> get _filteredTransactions {
    final allTransactions = WalletTransaction.getMockData();
    final selectedMonth = _months[_selectedMonthTab];
    return allTransactions.where((t) => t.month == selectedMonth).toList();
  }

  void _copyAccountNumber() {
    Clipboard.setData(ClipboardData(text: _accountNumber));
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('คัดลอกเลขบัญชีแล้ว'), duration: Duration(seconds: 2)));
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Header
          Container(
            decoration: const BoxDecoration(gradient: AppColors.blueGradient),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 12.0),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: AppColors.textOnPrimary),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                    const Expanded(
                      child: Text(
                        'วอลเล็ต',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: AppColors.textOnPrimary, fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(width: 48),
                  ],
                ),
              ),
            ),
          ),
          // Content
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // Wallet Card
                  WalletCard(
                    accountNumber: _accountNumber,
                    balance: _balance,
                    isAccountVisible: _isAccountVisible,
                    onToggleVisibility: () {
                      setState(() {
                        _isAccountVisible = !_isAccountVisible;
                      });
                    },
                    onCopyAccount: _copyAccountNumber,
                    onSettings: () {
                      Navigator.of(context).push(MaterialPageRoute(builder: (context) => const AccountSettingsPage()));
                    },
                  ),
                  // Quick Actions
                  WalletQuickActions(
                    onTransfer: () => _showSnackBar('โอนเงิน'),
                    onPayBill: () => _showSnackBar('จ่ายบิล'),
                    onTopUp: () {
                      Navigator.of(context).push(MaterialPageRoute(builder: (context) => const WalletTopUpPage()));
                    },
                    onScan: () => _showSnackBar('สแกน QR'),
                  ),
                  const SizedBox(height: 24),
                  // View Mode Tabs
                  _buildViewModeTabs(),
                  const SizedBox(height: 16),
                  // Month Filter Tabs
                  _buildMonthFilterTabs(),
                  const SizedBox(height: 8),
                  // Transaction List
                  _buildTransactionList(),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildViewModeTabs() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: AppColors.shadowGrey, blurRadius: 4, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          Expanded(
            child: _ViewModeTab(label: 'รายการเดินบัญชี', isSelected: _selectedViewTab == 0, onTap: () => setState(() => _selectedViewTab = 0)),
          ),
          Expanded(
            child: _ViewModeTab(label: 'สรุปยอดรายรับ/รายจ่าย', isSelected: _selectedViewTab == 1, onTap: () => setState(() => _selectedViewTab = 1)),
          ),
        ],
      ),
    );
  }

  Widget _buildMonthFilterTabs() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SizedBox(
        height: 40,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: _months.length,
          itemBuilder: (context, index) {
            final isSelected = _selectedMonthTab == index;
            return GestureDetector(
              onTap: () => setState(() => _selectedMonthTab = index),
              child: Container(
                margin: const EdgeInsets.only(right: 8),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.mainBlue : AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: isSelected ? AppColors.mainBlue : AppColors.border),
                ),
                alignment: Alignment.center,
                child: Text(
                  _months[index],
                  style: TextStyle(
                    color: isSelected ? AppColors.textOnPrimary : AppColors.textSecondary,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                    fontSize: 14,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildTransactionList() {
    final transactions = _filteredTransactions;

    if (_selectedViewTab == 1) {
      // Summary view placeholder
      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(color: AppColors.cardBackground, borderRadius: BorderRadius.circular(12)),
        child: Center(
          child: Column(
            children: [
              Icon(Icons.pie_chart_outline, size: 64, color: AppColors.textHint),
              const SizedBox(height: 16),
              Text('สรุปยอดรายรับ/รายจ่าย', style: TextStyle(fontSize: 16, color: AppColors.textSecondary)),
              const SizedBox(height: 8),
              Text('เร็วๆ นี้', style: TextStyle(fontSize: 14, color: AppColors.textHint)),
            ],
          ),
        ),
      );
    }

    if (transactions.isEmpty) {
      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(color: AppColors.cardBackground, borderRadius: BorderRadius.circular(12)),
        child: Center(
          child: Column(
            children: [
              Icon(Icons.receipt_long, size: 64, color: AppColors.textHint),
              const SizedBox(height: 16),
              Text('ไม่มีรายการ', style: TextStyle(fontSize: 16, color: AppColors.textSecondary)),
            ],
          ),
        ),
      );
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: AppColors.shadowGrey, blurRadius: 4, offset: const Offset(0, 2))],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Column(
          children: transactions.asMap().entries.map((entry) {
            final index = entry.key;
            final transaction = entry.value;
            return Column(
              children: [
                TransactionListItem(transaction: transaction),
                if (index < transactions.length - 1) const Divider(height: 1, indent: 72),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}

class _ViewModeTab extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _ViewModeTab({required this.label, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: isSelected ? AppColors.mainBlue : Colors.transparent, width: 2)),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 14, fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal, color: isSelected ? AppColors.mainBlue : AppColors.textSecondary),
        ),
      ),
    );
  }
}
