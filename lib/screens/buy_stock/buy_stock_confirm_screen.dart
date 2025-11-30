import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../widgets/buy_stock/section_card.dart';
import '../../widgets/buy_stock/info_row.dart';
import '../../widgets/buy_stock/payment_method_selector.dart';
import '../../widgets/buy_stock/bottom_action_buttons.dart';
import 'payment_method_selection_screen.dart';
import 'buy_stock_success_dialog.dart';

class BuyStockConfirmScreen extends StatefulWidget {
  final String stockType;
  final int quantity;
  final double pricePerShare;
  final double subtotal;
  final double vat;
  final double total;

  const BuyStockConfirmScreen({
    super.key,
    required this.stockType,
    required this.quantity,
    required this.pricePerShare,
    required this.subtotal,
    required this.vat,
    required this.total,
  });

  @override
  State<BuyStockConfirmScreen> createState() => _BuyStockConfirmScreenState();
}

class _BuyStockConfirmScreenState extends State<BuyStockConfirmScreen> {
  bool _isConfirmed = false;
  String _selectedPaymentMethod = 'wallet';
  String _selectedPaymentMethodLabel = 'วอลเล็ตสหกรณ์';
  final double _walletBalance = 5300.0;

  Future<void> _handlePaymentMethodSelection() async {
    final result = await Navigator.push<Map<String, String>>(
      context,
      MaterialPageRoute(builder: (context) => PaymentMethodSelectionScreen(selectedMethod: _selectedPaymentMethod)),
    );
    if (result != null && mounted) {
      setState(() {
        _selectedPaymentMethod = result['method']!;
        _selectedPaymentMethodLabel = result['label']!;
      });
    }
  }

  void _handleConfirm() {
    if (!_isConfirmed) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('กรุณายืนยันการชำระเงิน'),
          backgroundColor: Colors.red[600],
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.all(16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
      return;
    }
    // Show success dialog
    BuyStockSuccessDialog.show(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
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
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.check_circle_outline, color: Colors.white.withValues(alpha: 0.9), size: 24),
                          const SizedBox(width: 8),
                          const Text(
                            'ยืนยันรายการซื้อหุ้น',
                            style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 40),
                  ],
                ),
              ),
            ),
          ),
          // Scrollable content
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  // Summary card
                  SectionCard(
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'ยืนยันรายการซื้อหุ้น',
                                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                              ),
                              const SizedBox(height: 8),
                              Text(widget.stockType, style: TextStyle(fontSize: 14, color: Colors.grey[600])),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(color: AppColors.mainBlue.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(6)),
                                    child: const Text(
                                      'ซื้อ',
                                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.mainBlue),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    '${widget.quantity} หุ้น',
                                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '${widget.subtotal.toStringAsFixed(2)} บาท',
                                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.mainBlue),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(color: AppColors.mainBlue.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)),
                          child: const Icon(Icons.show_chart, color: AppColors.mainBlue, size: 32),
                        ),
                      ],
                    ),
                  ),
                  // Purchase details
                  SectionCard(
                    title: 'รายละเอียดการซื้อ',
                    child: Column(
                      children: [
                        InfoRow(label: 'จำนวนหุ้นที่จะซื้อ', value: widget.quantity.toString(), unit: 'หุ้น'),
                        const SizedBox(height: 16),
                        InfoRow(label: 'ทุนเรือนหุ้นต่อหุ้น', value: widget.pricePerShare.toStringAsFixed(2), unit: 'บาท'),
                        InfoRow(label: 'รวม', value: widget.subtotal.toStringAsFixed(2), unit: 'บาท', isDivider: true),
                        InfoRow(label: 'ภาษีมูลค่าเพิ่ม 7 %', value: widget.vat.toStringAsFixed(2), unit: 'บาท', isDivider: true),
                        InfoRow(label: 'รวมทั้งหมด', value: widget.total.toStringAsFixed(2), unit: 'บาท', isBold: true),
                      ],
                    ),
                  ),
                  // Payment source
                  SectionCard(
                    title: 'ชำระเงินจาก',
                    child: PaymentMethodSelector(
                      selectedMethod: _selectedPaymentMethod,
                      selectedMethodLabel: _selectedPaymentMethodLabel,
                      walletBalance: _walletBalance,
                      onTap: _handlePaymentMethodSelection,
                    ),
                  ),
                  // Confirmation checkbox
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: CheckboxListTile(
                      value: _isConfirmed,
                      onChanged: (value) {
                        setState(() {
                          _isConfirmed = value ?? false;
                        });
                      },
                      controlAffinity: ListTileControlAffinity.leading,
                      contentPadding: EdgeInsets.zero,
                      activeColor: AppColors.mainBlue,
                      title: const Text('ยืนยันให้ระบบชำระเงินค่าซื้อหุ้น', style: TextStyle(fontSize: 14, color: AppColors.textPrimary)),
                    ),
                  ),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomActionButtons(confirmText: 'ยืนยันการซื้อ', onCancel: () {}, onConfirm: _handleConfirm, isConfirmEnabled: _isConfirmed),
    );
  }
}
