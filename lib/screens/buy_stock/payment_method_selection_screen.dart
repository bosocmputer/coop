import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class PaymentMethodSelectionScreen extends StatefulWidget {
  final String selectedMethod;

  const PaymentMethodSelectionScreen({super.key, required this.selectedMethod});

  @override
  State<PaymentMethodSelectionScreen> createState() => _PaymentMethodSelectionScreenState();
}

class _PaymentMethodSelectionScreenState extends State<PaymentMethodSelectionScreen> {
  late String _selectedMethod;

  final List<Map<String, dynamic>> _cashlessPayments = [
    {'id': 'promptpay', 'label': 'Promptpay', 'description': 'สแกน QR คิวอาร์โค้ดเพื่อชำระเงิน', 'icon': Icons.qr_code_scanner},
  ];

  final List<Map<String, dynamic>> _linkedPayments = [
    {'id': 'truemoney', 'label': 'TrueMoney', 'icon': Icons.account_balance_wallet, 'badge': null},
    {'id': 'wallet', 'label': 'วอลเล็ตสหกรณ์', 'icon': Icons.wallet, 'badge': 'ปัจจุบัน'},
  ];

  final List<Map<String, dynamic>> _additionalPayments = [
    {'id': 'card', 'label': 'บัตรเครดิต/เดบิต', 'description': 'Mastercard, VISA, JCB, UnionPay', 'icon': Icons.credit_card},
    {'id': 'alipay', 'label': 'Alipay+', 'description': 'ชำระผ่าน Alipay', 'icon': Icons.payment},
  ];

  @override
  void initState() {
    super.initState();
    _selectedMethod = widget.selectedMethod;
  }

  String _getMethodLabel(String methodId) {
    final allMethods = [..._cashlessPayments, ..._linkedPayments, ..._additionalPayments];
    final method = allMethods.firstWhere((m) => m['id'] == methodId, orElse: () => {'label': 'วอลเล็ตสหกรณ์'});
    return method['label'] as String;
  }

  void _handleConfirm() {
    Navigator.pop(context, {'method': _selectedMethod, 'label': _getMethodLabel(_selectedMethod)});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'ช่องทางการชำระเงิน',
          style: TextStyle(color: AppColors.textPrimary, fontSize: 18, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  // Cashless payments
                  _buildSectionTitle('ชำระเงินง่ายขึ้นและไม่ใช้เงินสด'),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2))],
                    ),
                    child: Column(
                      children: _cashlessPayments
                          .map((method) => _buildPaymentOption(id: method['id'], label: method['label'], description: method['description'], icon: method['icon']))
                          .toList(),
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Linked payments
                  _buildSectionTitle('วิธีการชำระเงินที่ผูกไว้'),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2))],
                    ),
                    child: Column(
                      children: _linkedPayments
                          .asMap()
                          .entries
                          .map(
                            (entry) => _buildPaymentOption(
                              id: entry.value['id'],
                              label: entry.value['label'],
                              icon: entry.value['icon'],
                              badge: entry.value['badge'],
                              isLast: entry.key == _linkedPayments.length - 1,
                            ),
                          )
                          .toList(),
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Additional payments
                  _buildSectionTitle('เพิ่มช่องทางชำระเงิน'),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2))],
                    ),
                    child: Column(
                      children: _additionalPayments
                          .asMap()
                          .entries
                          .map(
                            (entry) => _buildPaymentOption(
                              id: entry.value['id'],
                              label: entry.value['label'],
                              description: entry.value['description'],
                              icon: entry.value['icon'],
                              isLast: entry.key == _additionalPayments.length - 1,
                            ),
                          )
                          .toList(),
                    ),
                  ),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ),
          // Bottom button
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 8, offset: const Offset(0, -2))],
            ),
            child: SafeArea(
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _handleConfirm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.mainBlue,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    elevation: 0,
                  ),
                  child: const Text('เลือก', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: Text(
        title,
        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.grey[700]),
      ),
    );
  }

  Widget _buildPaymentOption({required String id, required String label, String? description, required IconData icon, String? badge, bool isLast = false}) {
    final isSelected = _selectedMethod == id;
    return InkWell(
      onTap: () {
        setState(() {
          _selectedMethod = id;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: isLast ? null : Border(bottom: BorderSide(color: Colors.grey[200]!, width: 1)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: AppColors.mainBlue.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)),
              child: Icon(icon, color: AppColors.mainBlue, size: 24),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        label,
                        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                      ),
                      if (badge != null) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(color: AppColors.mainBlue.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(4)),
                          child: Text(
                            badge,
                            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.mainBlue),
                          ),
                        ),
                      ],
                    ],
                  ),
                  if (description != null) ...[const SizedBox(height: 4), Text(description, style: TextStyle(fontSize: 12, color: Colors.grey[600]))],
                ],
              ),
            ),
            Radio<String>(
              value: id,
              groupValue: _selectedMethod,
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    _selectedMethod = value;
                  });
                }
              },
              activeColor: AppColors.mainBlue,
            ),
          ],
        ),
      ),
    );
  }
}
