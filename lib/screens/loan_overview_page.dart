import 'package:flutter/material.dart';
import '../widgets/loan/loan_summary_card.dart';
import '../widgets/loan/loan_quick_actions.dart';
import '../widgets/loan/current_loan_details_section.dart';
import 'loan_request/select_loan_type_screen.dart';
import 'loan_report/loan_report_page.dart';
import 'loan_history/loan_payment_history_page.dart';
import '../theme/app_colors.dart';

class LoanOverviewPage extends StatelessWidget {
  const LoanOverviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock data
    const outstandingBalance = 80000.00;
    const totalLoanAmount = 130000.00;
    const nextDueDate = '5 ธันวาคม 2568';
    const nextDueAmount = 8500.00;

    const activeLoans = [
      LoanData(loanType: 'เงินกู้สามัญ', currentInstallment: 3, totalInstallments: 12, paidPercent: 35.0, remainingAmount: 65000.00, interestRate: 5.5),
      LoanData(loanType: 'เงินกู้ฉุกเฉิน', currentInstallment: 5, totalInstallments: 6, paidPercent: 50.0, remainingAmount: 15000.00, interestRate: 6.0),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Blue Header with gradient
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
                        'เงินกู้',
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
          // Scrollable content
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const LoanSummaryCard(outstandingBalance: outstandingBalance, totalLoanAmount: totalLoanAmount),
                  LoanQuickActions(
                    onNewLoan: () {
                      Navigator.of(context).push(MaterialPageRoute(builder: (context) => const SelectLoanTypeScreen()));
                    },
                    onLoanList: () {
                      Navigator.of(context).push(MaterialPageRoute(builder: (context) => const LoanReportPage()));
                    },
                    onHistory: () {
                      Navigator.of(context).push(MaterialPageRoute(builder: (context) => const LoanPaymentHistoryPage()));
                    },
                  ),
                  const CurrentLoanDetailsSection(nextDueDate: nextDueDate, nextDueAmount: nextDueAmount, activeLoans: activeLoans),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
