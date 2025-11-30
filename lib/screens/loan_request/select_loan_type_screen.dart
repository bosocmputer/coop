import 'package:flutter/material.dart';
import '../../models/loan_type.dart';
import '../../widgets/loan_request/loan_type_card.dart';
import 'loan_amount_screen.dart';
import '../../theme/app_colors.dart';

class SelectLoanTypeScreen extends StatefulWidget {
  const SelectLoanTypeScreen({super.key});

  @override
  State<SelectLoanTypeScreen> createState() => _SelectLoanTypeScreenState();
}

class _SelectLoanTypeScreenState extends State<SelectLoanTypeScreen> {
  LoanType? _selectedLoanType;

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
                    'เลือกประเภทเงินกู้',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                  ),
                  const SizedBox(height: 4),
                  const Text('กรุณาเลือกประเภทเงินกู้ที่ต้องการ', style: TextStyle(fontSize: 14, color: AppColors.textSecondary)),
                  const SizedBox(height: 20),
                  // Loan type cards
                  ...LoanType.mockLoanTypes.map(
                    (loanType) => LoanTypeCard(
                      loanType: loanType,
                      isSelected: _selectedLoanType == loanType,
                      onTap: () {
                        setState(() {
                          _selectedLoanType = loanType;
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Bottom button
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              boxShadow: [BoxShadow(color: AppColors.shadowGrey, blurRadius: 4, offset: const Offset(0, -2))],
            ),
            child: SafeArea(
              top: false,
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _selectedLoanType != null
                      ? () {
                          Navigator.of(context).push(MaterialPageRoute(builder: (context) => LoanAmountScreen(loanType: _selectedLoanType!)));
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.mainBlue,
                    disabledBackgroundColor: AppColors.borderDark,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text(
                    'ถัดไป',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textOnPrimary),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
