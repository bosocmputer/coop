import 'package:flutter/material.dart';
import '../../models/loan_type.dart';
import '../../widgets/loan_request/loan_summary_section.dart';
import '../../widgets/loan_request/loan_success_dialog.dart';
import '../../theme/app_colors.dart';

class LoanPurposeScreen extends StatefulWidget {
  final LoanType loanType;
  final double amount;
  final int installments;
  final double monthlyPayment;
  final double totalInterest;
  final double totalRepayment;

  const LoanPurposeScreen({
    super.key,
    required this.loanType,
    required this.amount,
    required this.installments,
    required this.monthlyPayment,
    required this.totalInterest,
    required this.totalRepayment,
  });

  @override
  State<LoanPurposeScreen> createState() => _LoanPurposeScreenState();
}

class _LoanPurposeScreenState extends State<LoanPurposeScreen> {
  final TextEditingController _purposeController = TextEditingController();

  @override
  void dispose() {
    _purposeController.dispose();
    super.dispose();
  }

  void _submitRequest() {
    if (_purposeController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('กรุณาระบุวัตถุประสงค์การกู้'), backgroundColor: Colors.red));
      return;
    }
    // Show success dialog
    LoanSuccessDialog.show(context);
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
                    'วัตถุประสงค์การกู้',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                  ),
                  const SizedBox(height: 4),
                  const Text('กรุณาระบุวัตถุประสงค์ในการใช้เงินกู้', style: TextStyle(fontSize: 14, color: AppColors.textSecondary)),
                  const SizedBox(height: 16),
                  // Purpose text field
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.cardBackground,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [BoxShadow(color: AppColors.shadowGrey, blurRadius: 4, offset: const Offset(0, 2))],
                    ),
                    child: TextField(
                      controller: _purposeController,
                      maxLines: 4,
                      decoration: InputDecoration(
                        hintText: 'เช่น ซ่อมแซมบ้าน, ค่าการศึกษาบุตร, เงินทุนหมุนเวียน',
                        hintStyle: TextStyle(fontSize: 14, color: AppColors.textHint),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: AppColors.border),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: AppColors.border),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: AppColors.mainBlue),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Summary section
                  LoanSummarySection(
                    loanTypeName: widget.loanType.name,
                    amount: widget.amount,
                    installments: widget.installments,
                    interestRate: widget.loanType.interestRate,
                    monthlyPayment: widget.monthlyPayment,
                  ),
                  const SizedBox(height: 16),
                  // Info note
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.mainBlue.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppColors.mainBlue.withOpacity(0.3)),
                    ),
                    child: const Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.info_outline, color: AppColors.mainBlue, size: 20),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'คำขอเงินกู้จะได้รับการพิจารณาภายใน 3-5 วันทำการ และจะมีการแจ้งผลผ่านทาง SMS หรือ อีเมล',
                            style: TextStyle(fontSize: 13, color: AppColors.mainBlueDark, height: 1.4),
                          ),
                        ),
                      ],
                    ),
                  ),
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
                      onPressed: _submitRequest,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.success,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text(
                        'ยืนยันส่งคำขอ',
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
