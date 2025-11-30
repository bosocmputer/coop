import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../theme/app_colors.dart';

class ChangeTransferLimitPage extends StatefulWidget {
  const ChangeTransferLimitPage({super.key});

  @override
  State<ChangeTransferLimitPage> createState() => _ChangeTransferLimitPageState();
}

class _ChangeTransferLimitPageState extends State<ChangeTransferLimitPage> {
  double limitToOtherWallets = 500000.0;
  double limitToBankAccounts = 500000.0;
  late TextEditingController _walletLimitController;
  late TextEditingController _bankLimitController;

  @override
  void initState() {
    super.initState();
    _walletLimitController = TextEditingController(text: _formatNumber(limitToOtherWallets));
    _bankLimitController = TextEditingController(text: _formatNumber(limitToBankAccounts));
  }

  @override
  void dispose() {
    _walletLimitController.dispose();
    _bankLimitController.dispose();
    super.dispose();
  }

  String _formatNumber(double value) {
    return value.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},');
  }

  double? _parseNumber(String text) {
    final cleanText = text.replaceAll(',', '');
    return double.tryParse(cleanText);
  }

  void _onConfirm() {
    final walletLimit = _parseNumber(_walletLimitController.text);
    final bankLimit = _parseNumber(_bankLimitController.text);

    if (walletLimit == null || walletLimit <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('กรุณากรอกวงเงินโอนไปบัญชีวอลเล็ตอื่นให้ถูกต้อง')));
      return;
    }
    if (bankLimit == null || bankLimit <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('กรุณากรอกวงเงินโอนไปบัญชีธนาคารให้ถูกต้อง')));
      return;
    }
    if (walletLimit > 500000 || bankLimit > 500000) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('วงเงินต้องไม่เกิน ฿500,000')));
      return;
    }

    setState(() {
      limitToOtherWallets = walletLimit;
      limitToBankAccounts = bankLimit;
    });
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('บันทึกวงเงินเรียบร้อยแล้ว')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Header with blue gradient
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
                      onPressed: () => Navigator.pop(context),
                    ),
                    const Expanded(
                      child: Text(
                        'เปลี่ยนแปลงวงเงินโอน',
                        style: TextStyle(color: AppColors.textOnPrimary, fontSize: 20, fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(width: 48), // Balance for back button
                  ],
                ),
              ),
            ),
          ),
          // Body
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Section 1 - Info Card (Rules)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.cardBackground,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [BoxShadow(color: AppColors.shadowGrey, blurRadius: 4, offset: const Offset(0, 2))],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'วงเงินในการโอนทั่วไปสำหรับวอลเล็ต (ต่อเดือน)',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                        ),
                        const SizedBox(height: 12),
                        _buildBulletPoint('รับและโอนเงินไปบัญชีอื่นรวมกันไม่เกิน ฿500,000/เดือน'),
                        const SizedBox(height: 8),
                        _buildBulletPoint('เปลี่ยนแปลงวงเงินได้ 20 ครั้ง/วัน'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Section 2 - Editable Limits Card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.cardBackground,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [BoxShadow(color: AppColors.shadowGrey, blurRadius: 4, offset: const Offset(0, 2))],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Field 1 - Wallet Limit
                        const Text(
                          'วงเงินโอนไปบัญชีวอลเล็ตอื่น',
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.textPrimary),
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _walletLimitController,
                          keyboardType: TextInputType.number,
                          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                          decoration: InputDecoration(
                            prefixText: '฿',
                            prefixStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                          ),
                          onChanged: (value) {
                            final parsed = _parseNumber(value);
                            if (parsed != null) {
                              _walletLimitController.text = _formatNumber(parsed);
                              _walletLimitController.selection = TextSelection.fromPosition(TextPosition(offset: _walletLimitController.text.length));
                            }
                          },
                        ),
                        const SizedBox(height: 20),
                        // Field 2 - Bank Limit
                        const Text(
                          'วงเงินโอนไปบัญชีธนาคาร',
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.textPrimary),
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _bankLimitController,
                          keyboardType: TextInputType.number,
                          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                          decoration: InputDecoration(
                            prefixText: '฿',
                            prefixStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                          ),
                          onChanged: (value) {
                            final parsed = _parseNumber(value);
                            if (parsed != null) {
                              _bankLimitController.text = _formatNumber(parsed);
                              _bankLimitController.selection = TextSelection.fromPosition(TextPosition(offset: _bankLimitController.text.length));
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Confirm Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _onConfirm,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.mainBlue,
                        foregroundColor: AppColors.textOnPrimary,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('ยืนยัน', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBulletPoint(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('•  ', style: TextStyle(fontSize: 14, color: AppColors.textSecondary)),
        Expanded(
          child: Text(text, style: const TextStyle(fontSize: 14, color: AppColors.textSecondary)),
        ),
      ],
    );
  }
}
