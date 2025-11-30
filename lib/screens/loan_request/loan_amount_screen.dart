import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../models/loan_type.dart';
import '../../widgets/loan_request/installment_selector.dart';
import '../../widgets/loan_request/calculation_card.dart';
import 'loan_purpose_screen.dart';
import '../../theme/app_colors.dart';

class LoanAmountScreen extends StatefulWidget {
  final LoanType loanType;

  const LoanAmountScreen({super.key, required this.loanType});

  @override
  State<LoanAmountScreen> createState() => _LoanAmountScreenState();
}

class _LoanAmountScreenState extends State<LoanAmountScreen> {
  final TextEditingController _amountController = TextEditingController();
  int _selectedInstallments = 12;
  double _amount = 0;

  double get _monthlyPayment {
    if (_amount <= 0 || _selectedInstallments <= 0) return 0;
    final monthlyRate = widget.loanType.interestRate / 100 / 12;
    final totalPayment = _amount * (1 + monthlyRate * _selectedInstallments);
    return totalPayment / _selectedInstallments;
  }

  double get _totalInterest {
    final monthlyRate = widget.loanType.interestRate / 100 / 12;
    return _amount * monthlyRate * _selectedInstallments;
  }

  double get _totalRepayment {
    return _amount + _totalInterest;
  }

  @override
  void initState() {
    super.initState();
    _amountController.addListener(_onAmountChanged);
  }

  void _onAmountChanged() {
    final text = _amountController.text.replaceAll(',', '');
    setState(() {
      _amount = double.tryParse(text) ?? 0;
    });
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  String _formatAmount(double amount) {
    return amount.toStringAsFixed(2).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Blue Header
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [AppColors.mainBlue, AppColors.mainBlueDark]),
            ),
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
                        'ขอเงินกู้ใหม่',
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
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Section header
                  const Text(
                    'กรอกรายละเอียด',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                  ),
                  const SizedBox(height: 4),
                  const Text('ระบุจำนวนเงินและระยะเวลาผ่อนชำระ', style: TextStyle(fontSize: 14, color: AppColors.textSecondary)),
                  const SizedBox(height: 20),
                  // Amount field
                  Container(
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
                          'จำนวนเงินที่ต้องการกู้ (บาท)',
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: _amountController,
                          keyboardType: TextInputType.number,
                          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                          decoration: InputDecoration(
                            prefixText: '฿ ',
                            prefixStyle: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.mainBlue),
                            hintText: '0',
                            hintStyle: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textHint),
                            filled: true,
                            fillColor: AppColors.background,
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text('วงเงินสูงสุด: ฿${_formatAmount(widget.loanType.maxAmount)}', style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Installment selector
                  const Text(
                    'ระยะเวลาผ่อนชำระ',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                  ),
                  const SizedBox(height: 16),
                  InstallmentSelector(
                    selectedInstallments: _selectedInstallments,
                    onSelected: (value) {
                      setState(() {
                        _selectedInstallments = value;
                      });
                    },
                  ),
                  const SizedBox(height: 24),
                  // Calculation card
                  if (_amount > 0) CalculationCard(monthlyPayment: _monthlyPayment, totalInterest: _totalInterest, totalRepayment: _totalRepayment),
                ],
              ),
            ),
          ),
          // Bottom buttons
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              boxShadow: [BoxShadow(color: AppColors.shadowGrey, blurRadius: 4, offset: const Offset(0, -2))],
            ),
            child: SafeArea(
              top: false,
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        side: const BorderSide(color: AppColors.mainBlue),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text(
                        'ย้อนกลับ',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.mainBlue),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _amount > 0 && _amount <= widget.loanType.maxAmount
                          ? () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => LoanPurposeScreen(
                                    loanType: widget.loanType,
                                    amount: _amount,
                                    installments: _selectedInstallments,
                                    monthlyPayment: _monthlyPayment,
                                    totalInterest: _totalInterest,
                                    totalRepayment: _totalRepayment,
                                  ),
                                ),
                              );
                            }
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.mainBlue,
                        disabledBackgroundColor: AppColors.borderDark,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text(
                        'ถัดไป',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textOnPrimary),
                      ),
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
}
