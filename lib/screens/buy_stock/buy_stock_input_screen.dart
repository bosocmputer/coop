import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import 'package:flutter/services.dart';
import '../../widgets/buy_stock/section_card.dart';
import '../../widgets/buy_stock/dropdown_field.dart';
import '../../widgets/buy_stock/input_field_card.dart';
import '../../widgets/buy_stock/info_row.dart';
import '../../widgets/buy_stock/bottom_action_buttons.dart';
import 'buy_stock_confirm_screen.dart';

class BuyStockInputScreen extends StatefulWidget {
  const BuyStockInputScreen({super.key});

  @override
  State<BuyStockInputScreen> createState() => _BuyStockInputScreenState();
}

class _BuyStockInputScreenState extends State<BuyStockInputScreen> {
  String _selectedStockType = 'ทุนเรือนหุ้น';
  int _quantity = 10;
  final int _monthlyShares = 10;
  final double _pricePerShare = 50.0;
  final double _currentTotalValue = 125000.0;
  final int _maxShares = 50;
  final List<String> _stockTypes = ['ทุนเรือนหุ้น', 'หุ้นการเกษตร', 'หุ้น OTOP'];

  double get _subtotal => _quantity * _pricePerShare;
  double get _vat => _subtotal * 0.07;
  double get _total => _subtotal + _vat;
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
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            BuyStockConfirmScreen(stockType: _selectedStockType, quantity: _quantity, pricePerShare: _pricePerShare, subtotal: _subtotal, vat: _vat, total: _total),
      ),
    );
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
                          Icon(Icons.shopping_cart, color: Colors.white.withValues(alpha: 0.9), size: 24),
                          const SizedBox(width: 8),
                          const Text(
                            'กรอกข้อมูลซื้อหุ้น',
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
                          'เลือกหุ้นที่จะซื้อ',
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
                          'กรอกจำนวนหุ้น',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                        ),
                        const SizedBox(height: 8),
                        Text('กรุณากรอกจำนวนหุ้น และทุนเรือนหุ้นสะสมรายเดือนที่ต้องการ', style: TextStyle(fontSize: 13, color: Colors.grey[600])),
                        const SizedBox(height: 16),
                        InputFieldCard(
                          label: 'จำนวนหุ้นที่ต้องการซื้อ',
                          value: _quantity.toString(),
                          helperText: 'สูงสุดไม่เกิน $_maxShares หุ้น',
                          isError: !_isValidQuantity,
                          icon: Icons.show_chart,
                          iconColor: AppColors.mainBlue,
                          keyboardType: TextInputType.number,
                          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                          onChanged: (value) {
                            setState(() {
                              _quantity = int.tryParse(value) ?? 0;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                  // Monthly accumulation section
                  SectionCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'หุ้นสะสมรายเดือน',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '$_monthlyShares หุ้น',
                          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.mainBlue),
                        ),
                      ],
                    ),
                  ),
                  // Current share info section
                  SectionCard(
                    title: 'ข้อมูลหุ้นปัจจุบัน',
                    titleIcon: Icons.info_outline,
                    child: Column(
                      children: [
                        InfoRow(label: 'ทุนเรือนหุ้นต่อหุ้น', value: _pricePerShare.toStringAsFixed(2), unit: 'บาท'),
                        InfoRow(label: 'ทุนเรือนหุ้นสะสมรวม', value: _currentTotalValue.toStringAsFixed(2), unit: 'บาท'),
                      ],
                    ),
                  ),
                  // Cost summary section
                  SectionCard(
                    title: 'สรุปค่าใช้จ่าย',
                    titleIcon: Icons.receipt_long,
                    child: Column(
                      children: [
                        InfoRow(label: 'รวมทั้งหมด', value: _subtotal.toStringAsFixed(2), unit: 'บาท'),
                        InfoRow(label: 'Vat 7%', value: _vat.toStringAsFixed(2), unit: 'บาท'),
                        const Divider(),
                        InfoRow(label: 'ยอดรวมทั้งหมด', value: _total.toStringAsFixed(2), unit: 'บาท', isBold: true),
                      ],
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
        confirmText: 'ซื้อหุ้น',
        onCancel: () => Navigator.pop(context),
        onConfirm: _handleConfirm,
        isConfirmEnabled: _isValidQuantity,
      ),
    );
  }
}
