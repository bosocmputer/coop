import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../models/stock_transaction.dart';
import '../widgets/detail/transaction_header.dart';
import '../widgets/detail/detail_section.dart';

class StockOrderDetailPage extends StatelessWidget {
  final StockTransaction transaction;

  const StockOrderDetailPage({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Blue Header with Back Button
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [AppColors.mainBlue, AppColors.mainBlueDark]),
            ),
            child: SafeArea(
              bottom: false,
              child: Column(
                children: [
                  // Header with back button and title
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 12.0),
                    child: Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back, color: Colors.white),
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                        ),
                        const Expanded(
                          child: Text(
                            'รายละเอียดคำสั่งซื้อ/ขาย',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                        ),
                        const SizedBox(width: 48), // Balance the back button
                      ],
                    ),
                  ),
                  // Transaction Header Card
                  TransactionHeader(transaction: transaction),
                ],
              ),
            ),
          ),
          // Scrollable content
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [const SizedBox(height: 8), _buildTransactionDetailsSection(), _buildPaymentDetailsSection(), _buildReceiveDetailsSection(), const SizedBox(height: 20)],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionDetailsSection() {
    return DetailSection(
      title: 'รายละเอียดธุรกรรม',
      icon: Icons.receipt_long,
      rows: [
        DetailRow(label: 'ประเภท', value: transaction.statusText, isBold: true),
        DetailRow(label: 'วันที่ทำรายการ', value: transaction.orderDate ?? transaction.dateTimeText),
        DetailRow(label: 'ราคาต่อหุ้น', value: '${transaction.pricePerShare.toStringAsFixed(2)} บาท'),
        DetailRow(label: 'จำนวนหุ้น', value: '${transaction.quantity.toStringAsFixed(0)} หุ้น'),
        DetailRow(label: 'มูลค่าหุ้น', value: '${transaction.grossAmount.toStringAsFixed(2)} บาท'),
        if (transaction.fee != null && transaction.fee! > 0) DetailRow(label: 'ค่าธรรมเนียม', value: '${transaction.fee!.toStringAsFixed(2)} บาท'),
        if (transaction.tax != null && transaction.tax! > 0) DetailRow(label: 'ภาษี', value: '${transaction.tax!.toStringAsFixed(2)} บาท'),
        DetailRow(
          label: 'ยอดรวม',
          value: '${transaction.netAmount.abs().toStringAsFixed(2)} บาท',
          valueColor: transaction.isBuy ? AppColors.success : AppColors.error,
          isBold: true,
        ),
      ],
    );
  }

  Widget _buildPaymentDetailsSection() {
    if (transaction.paymentAccountName == null) {
      return const SizedBox.shrink();
    }
    return DetailSection(
      title: 'ข้อมูลการจ่ายเงิน',
      icon: Icons.account_balance_wallet,
      rows: [
        DetailRow(label: 'บัญชีที่จ่าย', value: transaction.paymentAccountName!),
        if (transaction.paymentDate != null) DetailRow(label: 'วันที่จ่าย', value: transaction.paymentDate!),
        if (transaction.paymentRefNo != null) DetailRow(label: 'เลขที่อ้างอิง', value: transaction.paymentRefNo!),
      ],
    );
  }

  Widget _buildReceiveDetailsSection() {
    if (transaction.receiveAccountName == null) {
      return const SizedBox.shrink();
    }
    return DetailSection(
      title: 'ข้อมูลการรับเงิน',
      icon: Icons.savings,
      rows: [
        DetailRow(label: 'บัญชีที่รับ', value: transaction.receiveAccountName!),
        if (transaction.receiveRefNo != null) DetailRow(label: 'เลขที่อ้างอิง', value: transaction.receiveRefNo!),
      ],
    );
  }
}
