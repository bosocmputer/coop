import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import 'package:flutter/services.dart';
import '../../widgets/buy_stock/section_card.dart';
import '../../widgets/buy_stock/dropdown_field.dart';
import '../../widgets/buy_stock/input_field_card.dart';
import '../../widgets/buy_stock/info_row.dart';
import '../../widgets/buy_stock/payment_method_selector.dart';
import '../../widgets/buy_stock/bottom_action_buttons.dart';
import 'sell_stock_success_dialog.dart';

class SellStockScreen extends StatefulWidget {
  const SellStockScreen({super.key});

  @override
  State<SellStockScreen> createState() => _SellStockScreenState();
}

class _SellStockScreenState extends State<SellStockScreen> {
  String _selectedStockType = 'ทุนเรือนหุ้น';
  double _quantity = 1.0;
  final double _pricePerShare = 50.0;
  final double _walletBalance = 5300.0;
  final int _maxShares = 2500; // Current owned shares
  final List<String> _stockTypes = ['ทุนเรือนหุ้น', 'หุ้นการเกษตร', 'หุ้น OTOP'];

  double get _grossAmount => _quantity * _pricePerShare;
  double get _withholdingTax => _grossAmount * 0.0011; // 0.11%
  double get _netAmount => _grossAmount - _withholdingTax;
  bool get _isValidQuantity => _quantity > 0 && _quantity <= _maxShares;

  void _handleConfirm() {
    if (!_isValidQuantity) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('กรุณากรอกจำนวนหุ้นระหว่าง 1-$_maxShares หุ้น'),
          backgroundColor: Colors.red[600],
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.all(16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
      return;
    }
    // Show success dialog
    SellStockSuccessDialog.show(context, netAmount: _netAmount);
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
                      icon: const Icon(Icons.close, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.sell, color: Colors.white.withValues(alpha: 0.9), size: 24),
                          const SizedBox(width: 8),
                          const Text(
                            'รายละเอียดการขาย',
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
                  // Select share type section
                  SectionCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'เลือกหุ้นที่จะขาย',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                        ),
                        const SizedBox(height: 12),
                        DropdownField(
                          value: _selectedStockType,
                          items: _stockTypes,
                          onChanged: (value) {
                            if (value != null) {
                              setState(() {
                                _selectedStockType = value;
                              });
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                  // Enter quantity section
                  SectionCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'จำนวนหุ้นที่จะขาย',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                        ),
                        const SizedBox(height: 8),
                        Text('กรุณากรอกจำนวนหุ้นที่ต้องการขาย', style: TextStyle(fontSize: 13, color: Colors.grey[600])),
                        const SizedBox(height: 16),
                        InputFieldCard(
                          label: 'จำนวนหุ้นที่ต้องการขาย',
                          value: _quantity.toStringAsFixed(2),
                          helperText: 'สูงสุดไม่เกิน $_maxShares หุ้น',
                          isError: !_isValidQuantity,
                          icon: Icons.sell,
                          iconColor: AppColors.error,
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                          inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}'))],
                          onChanged: (value) {
                            setState(() {
                              _quantity = double.tryParse(value) ?? 0;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                  // Calculation details
                  SectionCard(
                    title: 'รายละเอียดการคำนวณ',
                    titleIcon: Icons.calculate,
                    child: Column(
                      children: [
                        InfoRow(label: 'ทุนเรือนหุ้นต่อหุ้น', value: _pricePerShare.toStringAsFixed(2), unit: 'บาท'),
                        InfoRow(label: 'รวม', value: _grossAmount.toStringAsFixed(2), unit: 'บาท', isDivider: true),
                        InfoRow(label: 'หัก ณ ที่จ่าย 0.11%', value: _withholdingTax.toStringAsFixed(2), unit: 'บาท', isDivider: true),
                        InfoRow(label: 'รวมทั้งหมด', value: _netAmount.toStringAsFixed(2), unit: 'บาท', isBold: true),
                      ],
                    ),
                  ),
                  // Payment destination
                  SectionCard(
                    title: 'รับเงินเข้า',
                    child: PaymentMethodSelector(
                      selectedMethod: 'wallet',
                      selectedMethodLabel: 'วอลเล็ตสหกรณ์',
                      walletBalance: _walletBalance,
                      onTap: () {
                        // TODO: Implement payment method selection for receiving
                      },
                    ),
                  ),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomActionButtons(
        cancelText: 'ยกเลิก',
        confirmText: 'ขายหุ้น',
        onCancel: () => Navigator.pop(context),
        onConfirm: _handleConfirm,
        isConfirmEnabled: _isValidQuantity,
      ),
    );
  }
}
